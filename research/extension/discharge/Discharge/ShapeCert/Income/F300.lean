import Discharge.ShapeCert.Income.GN040P013Done
import Discharge.ShapeCert.Income.GN040P014
import Discharge.ShapeCert.Income.GN039P013Done
import Discharge.ShapeCert.Income.GN039P014Done
import Discharge.ShapeCert.Income.GN039P015
import Discharge.ShapeCert.Income.GN038P014Done
import Discharge.ShapeCert.Income.GN038P015Done
import Discharge.ShapeCert.Income.GN038P016
import Discharge.ShapeCert.Income.GN037P015Done
import Discharge.ShapeCert.Income.GN037P016Done
import Discharge.ShapeCert.Income.GN037P017
import Discharge.ShapeCert.Income.GN036P016Done
import Discharge.ShapeCert.Income.GN036P017Done
import Discharge.ShapeCert.Income.GN036P018
import Discharge.ShapeCert.Income.GN035P017Done
import Discharge.ShapeCert.Income.GN035P018Done
import Discharge.ShapeCert.Income.GN035P019
import Discharge.ShapeCert.Income.GN034P018Done
import Discharge.ShapeCert.Income.GN034P019Done
import Discharge.ShapeCert.Income.GN034P020
import Discharge.ShapeCert.Income.GN033P019Done
import Discharge.ShapeCert.Income.GN033P020Done
import Discharge.ShapeCert.Income.GN033P021
import Discharge.ShapeCert.Income.GN032P020Done
import Discharge.ShapeCert.Income.GN032P021Done
import Discharge.ShapeCert.Income.GN032P022
import Discharge.ShapeCert.Income.GN031P021Done
import Discharge.ShapeCert.Income.GN031P022Done
import Discharge.ShapeCert.Income.GN031P023
import Discharge.ShapeCert.Income.GN030P022Done
import Discharge.ShapeCert.Income.GN030P023Done
import Discharge.ShapeCert.Income.GN030P024
import Discharge.ShapeCert.Income.GN029P023Done
import Discharge.ShapeCert.Income.GN029P024Done
import Discharge.ShapeCert.Income.GN029P025
import Discharge.ShapeCert.Income.GN028P024Done
import Discharge.ShapeCert.Income.GN028P025Done
import Discharge.ShapeCert.Income.GN028P026
import Discharge.ShapeCert.Income.GN027P025Done
import Discharge.ShapeCert.Income.GN027P026Done
import Discharge.ShapeCert.Income.GN027P027
import Discharge.ShapeCert.Income.GN026P026Done
import Discharge.ShapeCert.Income.GN026P027Done
import Discharge.ShapeCert.Income.GN026P028
import Discharge.ShapeCert.Income.GN025P027Done
import Discharge.ShapeCert.Income.GN025P028Done
import Discharge.ShapeCert.Income.GN025P029
import Discharge.ShapeCert.Income.GN024P028Done
import Discharge.ShapeCert.Income.GN024P029Done
import Discharge.ShapeCert.Income.GN024P030
import Discharge.ShapeCert.Income.GN023P029Done
import Discharge.ShapeCert.Income.GN023P030Done
import Discharge.ShapeCert.Income.GN023P031
import Discharge.ShapeCert.Income.GN022P030Done
import Discharge.ShapeCert.Income.GN022P031Done
import Discharge.ShapeCert.Income.GN022P032
import Discharge.ShapeCert.Income.GN021P031Done
import Discharge.ShapeCert.Income.GN021P032Done
import Discharge.ShapeCert.Income.GN021P033
import Discharge.ShapeCert.Income.GN020P032Done
import Discharge.ShapeCert.Income.GN020P033Done
import Discharge.ShapeCert.Income.GN020P034
import Discharge.ShapeCert.Income.GN019P033Done
import Discharge.ShapeCert.Income.GN019P034Done
import Discharge.ShapeCert.Income.GN019P035
import Discharge.ShapeCert.Income.GN018P034Done
import Discharge.ShapeCert.Income.GN018P035Done
import Discharge.ShapeCert.Income.GN018P036
import Discharge.ShapeCert.Income.GN017P035Done
import Discharge.ShapeCert.Income.GN017P036Done
import Discharge.ShapeCert.Income.GN017P037
import Discharge.ShapeCert.Income.GN016P036Done
import Discharge.ShapeCert.Income.GN016P037Done
import Discharge.ShapeCert.Income.GN016P038
import Discharge.ShapeCert.Income.GN015P037Done
import Discharge.ShapeCert.Income.GN015P038Done
import Discharge.ShapeCert.Income.GN015P039
import Discharge.ShapeCert.Income.GN014P038Done
import Discharge.ShapeCert.Income.GN014P039Done
import Discharge.ShapeCert.Income.GN014P040
import Discharge.ShapeCert.Income.GN013P039Done
import Discharge.ShapeCert.Income.GN013P040Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F300

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip300N40 : RowDone Charts.extra .double₂ .central false (-40) :=
    checkedRow (-40) 13 14 (by decide +kernel)
        (Segment.join 13
        (Segment.one GN040P013Done.paid300)
        (Segment.one GN040P014.paid300))

private theorem strip300N39 : RowDone Charts.extra .double₂ .central false (-39) :=
    checkedRow (-39) 13 15 (by decide +kernel)
        (Segment.join 14
        (Segment.join 13
        (Segment.one GN039P013Done.paid300)
        (Segment.one GN039P014Done.paid300))
        (Segment.one GN039P015.paid300))

private theorem strip300N38 : RowDone Charts.extra .double₂ .central false (-38) :=
    checkedRow (-38) 14 16 (by decide +kernel)
        (Segment.join 15
        (Segment.join 14
        (Segment.one GN038P014Done.paid300)
        (Segment.one GN038P015Done.paid300))
        (Segment.one GN038P016.paid300))

private theorem strip300N37 : RowDone Charts.extra .double₂ .central false (-37) :=
    checkedRow (-37) 15 17 (by decide +kernel)
        (Segment.join 16
        (Segment.join 15
        (Segment.one GN037P015Done.paid300)
        (Segment.one GN037P016Done.paid300))
        (Segment.one GN037P017.paid300))

private theorem strip300N36 : RowDone Charts.extra .double₂ .central false (-36) :=
    checkedRow (-36) 16 18 (by decide +kernel)
        (Segment.join 17
        (Segment.join 16
        (Segment.one GN036P016Done.paid300)
        (Segment.one GN036P017Done.paid300))
        (Segment.one GN036P018.paid300))

private theorem strip300N35 : RowDone Charts.extra .double₂ .central false (-35) :=
    checkedRow (-35) 17 19 (by decide +kernel)
        (Segment.join 18
        (Segment.join 17
        (Segment.one GN035P017Done.paid300)
        (Segment.one GN035P018Done.paid300))
        (Segment.one GN035P019.paid300))

private theorem strip300N34 : RowDone Charts.extra .double₂ .central false (-34) :=
    checkedRow (-34) 18 20 (by decide +kernel)
        (Segment.join 19
        (Segment.join 18
        (Segment.one GN034P018Done.paid300)
        (Segment.one GN034P019Done.paid300))
        (Segment.one GN034P020.paid300))

private theorem strip300N33 : RowDone Charts.extra .double₂ .central false (-33) :=
    checkedRow (-33) 19 21 (by decide +kernel)
        (Segment.join 20
        (Segment.join 19
        (Segment.one GN033P019Done.paid300)
        (Segment.one GN033P020Done.paid300))
        (Segment.one GN033P021.paid300))

private theorem strip300N32 : RowDone Charts.extra .double₂ .central false (-32) :=
    checkedRow (-32) 20 22 (by decide +kernel)
        (Segment.join 21
        (Segment.join 20
        (Segment.one GN032P020Done.paid300)
        (Segment.one GN032P021Done.paid300))
        (Segment.one GN032P022.paid300))

private theorem strip300N31 : RowDone Charts.extra .double₂ .central false (-31) :=
    checkedRow (-31) 21 23 (by decide +kernel)
        (Segment.join 22
        (Segment.join 21
        (Segment.one GN031P021Done.paid300)
        (Segment.one GN031P022Done.paid300))
        (Segment.one GN031P023.paid300))

private theorem strip300N30 : RowDone Charts.extra .double₂ .central false (-30) :=
    checkedRow (-30) 22 24 (by decide +kernel)
        (Segment.join 23
        (Segment.join 22
        (Segment.one GN030P022Done.paid300)
        (Segment.one GN030P023Done.paid300))
        (Segment.one GN030P024.paid300))

private theorem strip300N29 : RowDone Charts.extra .double₂ .central false (-29) :=
    checkedRow (-29) 23 25 (by decide +kernel)
        (Segment.join 24
        (Segment.join 23
        (Segment.one GN029P023Done.paid300)
        (Segment.one GN029P024Done.paid300))
        (Segment.one GN029P025.paid300))

private theorem strip300N28 : RowDone Charts.extra .double₂ .central false (-28) :=
    checkedRow (-28) 24 26 (by decide +kernel)
        (Segment.join 25
        (Segment.join 24
        (Segment.one GN028P024Done.paid300)
        (Segment.one GN028P025Done.paid300))
        (Segment.one GN028P026.paid300))

private theorem strip300N27 : RowDone Charts.extra .double₂ .central false (-27) :=
    checkedRow (-27) 25 27 (by decide +kernel)
        (Segment.join 26
        (Segment.join 25
        (Segment.one GN027P025Done.paid300)
        (Segment.one GN027P026Done.paid300))
        (Segment.one GN027P027.paid300))

private theorem strip300N26 : RowDone Charts.extra .double₂ .central false (-26) :=
    checkedRow (-26) 26 28 (by decide +kernel)
        (Segment.join 27
        (Segment.join 26
        (Segment.one GN026P026Done.paid300)
        (Segment.one GN026P027Done.paid300))
        (Segment.one GN026P028.paid300))

private theorem strip300N25 : RowDone Charts.extra .double₂ .central false (-25) :=
    checkedRow (-25) 27 29 (by decide +kernel)
        (Segment.join 28
        (Segment.join 27
        (Segment.one GN025P027Done.paid300)
        (Segment.one GN025P028Done.paid300))
        (Segment.one GN025P029.paid300))

private theorem strip300N24 : RowDone Charts.extra .double₂ .central false (-24) :=
    checkedRow (-24) 28 30 (by decide +kernel)
        (Segment.join 29
        (Segment.join 28
        (Segment.one GN024P028Done.paid300)
        (Segment.one GN024P029Done.paid300))
        (Segment.one GN024P030.paid300))

private theorem strip300N23 : RowDone Charts.extra .double₂ .central false (-23) :=
    checkedRow (-23) 29 31 (by decide +kernel)
        (Segment.join 30
        (Segment.join 29
        (Segment.one GN023P029Done.paid300)
        (Segment.one GN023P030Done.paid300))
        (Segment.one GN023P031.paid300))

private theorem strip300N22 : RowDone Charts.extra .double₂ .central false (-22) :=
    checkedRow (-22) 30 32 (by decide +kernel)
        (Segment.join 31
        (Segment.join 30
        (Segment.one GN022P030Done.paid300)
        (Segment.one GN022P031Done.paid300))
        (Segment.one GN022P032.paid300))

private theorem strip300N21 : RowDone Charts.extra .double₂ .central false (-21) :=
    checkedRow (-21) 31 33 (by decide +kernel)
        (Segment.join 32
        (Segment.join 31
        (Segment.one GN021P031Done.paid300)
        (Segment.one GN021P032Done.paid300))
        (Segment.one GN021P033.paid300))

private theorem strip300N20 : RowDone Charts.extra .double₂ .central false (-20) :=
    checkedRow (-20) 32 34 (by decide +kernel)
        (Segment.join 33
        (Segment.join 32
        (Segment.one GN020P032Done.paid300)
        (Segment.one GN020P033Done.paid300))
        (Segment.one GN020P034.paid300))

private theorem strip300N19 : RowDone Charts.extra .double₂ .central false (-19) :=
    checkedRow (-19) 33 35 (by decide +kernel)
        (Segment.join 34
        (Segment.join 33
        (Segment.one GN019P033Done.paid300)
        (Segment.one GN019P034Done.paid300))
        (Segment.one GN019P035.paid300))

private theorem strip300N18 : RowDone Charts.extra .double₂ .central false (-18) :=
    checkedRow (-18) 34 36 (by decide +kernel)
        (Segment.join 35
        (Segment.join 34
        (Segment.one GN018P034Done.paid300)
        (Segment.one GN018P035Done.paid300))
        (Segment.one GN018P036.paid300))

private theorem strip300N17 : RowDone Charts.extra .double₂ .central false (-17) :=
    checkedRow (-17) 35 37 (by decide +kernel)
        (Segment.join 36
        (Segment.join 35
        (Segment.one GN017P035Done.paid300)
        (Segment.one GN017P036Done.paid300))
        (Segment.one GN017P037.paid300))

private theorem strip300N16 : RowDone Charts.extra .double₂ .central false (-16) :=
    checkedRow (-16) 36 38 (by decide +kernel)
        (Segment.join 37
        (Segment.join 36
        (Segment.one GN016P036Done.paid300)
        (Segment.one GN016P037Done.paid300))
        (Segment.one GN016P038.paid300))

private theorem strip300N15 : RowDone Charts.extra .double₂ .central false (-15) :=
    checkedRow (-15) 37 39 (by decide +kernel)
        (Segment.join 38
        (Segment.join 37
        (Segment.one GN015P037Done.paid300)
        (Segment.one GN015P038Done.paid300))
        (Segment.one GN015P039.paid300))

private theorem strip300N14 : RowDone Charts.extra .double₂ .central false (-14) :=
    checkedRow (-14) 38 40 (by decide +kernel)
        (Segment.join 39
        (Segment.join 38
        (Segment.one GN014P038Done.paid300)
        (Segment.one GN014P039Done.paid300))
        (Segment.one GN014P040.paid300))

private theorem strip300N13 : RowDone Charts.extra .double₂ .central false (-13) :=
    checkedRow (-13) 39 40 (by decide +kernel)
        (Segment.join 39
        (Segment.one GN013P039Done.paid300)
        (Segment.one GN013P040Done.paid300))

theorem frame300 : Complete Charts.extra .double₂ .central false :=
    checkedFrame (-40) (-13) (by decide +kernel)
        (Segment.join (-27)
        (Segment.join (-34)
        (Segment.join (-37)
        (Segment.join (-39)
        (Segment.join (-40)
        (Segment.one strip300N40)
        (Segment.one strip300N39))
        (Segment.join (-38)
        (Segment.one strip300N38)
        (Segment.one strip300N37)))
        (Segment.join (-35)
        (Segment.join (-36)
        (Segment.one strip300N36)
        (Segment.one strip300N35))
        (Segment.one strip300N34)))
        (Segment.join (-30)
        (Segment.join (-32)
        (Segment.join (-33)
        (Segment.one strip300N33)
        (Segment.one strip300N32))
        (Segment.join (-31)
        (Segment.one strip300N31)
        (Segment.one strip300N30)))
        (Segment.join (-28)
        (Segment.join (-29)
        (Segment.one strip300N29)
        (Segment.one strip300N28))
        (Segment.one strip300N27))))
        (Segment.join (-20)
        (Segment.join (-23)
        (Segment.join (-25)
        (Segment.join (-26)
        (Segment.one strip300N26)
        (Segment.one strip300N25))
        (Segment.join (-24)
        (Segment.one strip300N24)
        (Segment.one strip300N23)))
        (Segment.join (-21)
        (Segment.join (-22)
        (Segment.one strip300N22)
        (Segment.one strip300N21))
        (Segment.one strip300N20)))
        (Segment.join (-16)
        (Segment.join (-18)
        (Segment.join (-19)
        (Segment.one strip300N19)
        (Segment.one strip300N18))
        (Segment.join (-17)
        (Segment.one strip300N17)
        (Segment.one strip300N16)))
        (Segment.join (-14)
        (Segment.join (-15)
        (Segment.one strip300N15)
        (Segment.one strip300N14))
        (Segment.one strip300N13)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F300
