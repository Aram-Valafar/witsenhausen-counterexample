import Discharge.ShapeCert.Income.GP014P067Done
import Discharge.ShapeCert.Income.GP014P068Done
import Discharge.ShapeCert.Income.GP015P067
import Discharge.ShapeCert.Income.GP015P068Done
import Discharge.ShapeCert.Income.GP015P069Done
import Discharge.ShapeCert.Income.GP016P068
import Discharge.ShapeCert.Income.GP016P069Done
import Discharge.ShapeCert.Income.GP016P070Done
import Discharge.ShapeCert.Income.GP017P069
import Discharge.ShapeCert.Income.GP017P070Done
import Discharge.ShapeCert.Income.GP017P071Done
import Discharge.ShapeCert.Income.GP018P070
import Discharge.ShapeCert.Income.GP018P071Done
import Discharge.ShapeCert.Income.GP018P072Done
import Discharge.ShapeCert.Income.GP019P071
import Discharge.ShapeCert.Income.GP019P072Done
import Discharge.ShapeCert.Income.GP019P073Done
import Discharge.ShapeCert.Income.GP020P072
import Discharge.ShapeCert.Income.GP020P073Done
import Discharge.ShapeCert.Income.GP020P074Done
import Discharge.ShapeCert.Income.GP021P073
import Discharge.ShapeCert.Income.GP021P074Done
import Discharge.ShapeCert.Income.GP021P075Done
import Discharge.ShapeCert.Income.GP022P074
import Discharge.ShapeCert.Income.GP022P075Done
import Discharge.ShapeCert.Income.GP022P076Done
import Discharge.ShapeCert.Income.GP023P075
import Discharge.ShapeCert.Income.GP023P076Done
import Discharge.ShapeCert.Income.GP023P077Done
import Discharge.ShapeCert.Income.GP024P076
import Discharge.ShapeCert.Income.GP024P077Done
import Discharge.ShapeCert.Income.GP024P078Done
import Discharge.ShapeCert.Income.GP025P077
import Discharge.ShapeCert.Income.GP025P078Done
import Discharge.ShapeCert.Income.GP025P079Done
import Discharge.ShapeCert.Income.GP026P078
import Discharge.ShapeCert.Income.GP026P079Done
import Discharge.ShapeCert.Income.GP026P080Done
import Discharge.ShapeCert.Income.GP027P079
import Discharge.ShapeCert.Income.GP027P080Done
import Discharge.ShapeCert.Income.GP027P081Done
import Discharge.ShapeCert.Income.GP028P080
import Discharge.ShapeCert.Income.GP028P081Done
import Discharge.ShapeCert.Income.GP028P082Done
import Discharge.ShapeCert.Income.GP029P081
import Discharge.ShapeCert.Income.GP029P082Done
import Discharge.ShapeCert.Income.GP029P083Done
import Discharge.ShapeCert.Income.GP030P082
import Discharge.ShapeCert.Income.GP030P083Done
import Discharge.ShapeCert.Income.GP030P084Done
import Discharge.ShapeCert.Income.GP031P083
import Discharge.ShapeCert.Income.GP031P084Done
import Discharge.ShapeCert.Income.GP031P085Done
import Discharge.ShapeCert.Income.GP032P084
import Discharge.ShapeCert.Income.GP032P085Done
import Discharge.ShapeCert.Income.GP032P086Done
import Discharge.ShapeCert.Income.GP033P085
import Discharge.ShapeCert.Income.GP033P086Done
import Discharge.ShapeCert.Income.GP033P087Done
import Discharge.ShapeCert.Income.GP034P086
import Discharge.ShapeCert.Income.GP034P087Done
import Discharge.ShapeCert.Income.GP034P088Done
import Discharge.ShapeCert.Income.GP035P087
import Discharge.ShapeCert.Income.GP035P088Done
import Discharge.ShapeCert.Income.GP035P089Done
import Discharge.ShapeCert.Income.GP036P088
import Discharge.ShapeCert.Income.GP036P089Done
import Discharge.ShapeCert.Income.GP036P090Done
import Discharge.ShapeCert.Income.GP037P089
import Discharge.ShapeCert.Income.GP037P090Done
import Discharge.ShapeCert.Income.GP037P091Done
import Discharge.ShapeCert.Income.GP038P090
import Discharge.ShapeCert.Income.GP038P091Done
import Discharge.ShapeCert.Income.GP038P092Done
import Discharge.ShapeCert.Income.GP039P091
import Discharge.ShapeCert.Income.GP039P092Done
import Discharge.ShapeCert.Income.GP039P093Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F410

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip410P14 : RowDone Charts.extra .late₁ .first false 14 :=
    checkedRow 14 67 68 (by decide +kernel)
        (Segment.join 67
        (Segment.one GP014P067Done.paid410)
        (Segment.one GP014P068Done.paid410))

private theorem strip410P15 : RowDone Charts.extra .late₁ .first false 15 :=
    checkedRow 15 67 69 (by decide +kernel)
        (Segment.join 68
        (Segment.join 67
        (Segment.one GP015P067.paid410)
        (Segment.one GP015P068Done.paid410))
        (Segment.one GP015P069Done.paid410))

private theorem strip410P16 : RowDone Charts.extra .late₁ .first false 16 :=
    checkedRow 16 68 70 (by decide +kernel)
        (Segment.join 69
        (Segment.join 68
        (Segment.one GP016P068.paid410)
        (Segment.one GP016P069Done.paid410))
        (Segment.one GP016P070Done.paid410))

private theorem strip410P17 : RowDone Charts.extra .late₁ .first false 17 :=
    checkedRow 17 69 71 (by decide +kernel)
        (Segment.join 70
        (Segment.join 69
        (Segment.one GP017P069.paid410)
        (Segment.one GP017P070Done.paid410))
        (Segment.one GP017P071Done.paid410))

private theorem strip410P18 : RowDone Charts.extra .late₁ .first false 18 :=
    checkedRow 18 70 72 (by decide +kernel)
        (Segment.join 71
        (Segment.join 70
        (Segment.one GP018P070.paid410)
        (Segment.one GP018P071Done.paid410))
        (Segment.one GP018P072Done.paid410))

private theorem strip410P19 : RowDone Charts.extra .late₁ .first false 19 :=
    checkedRow 19 71 73 (by decide +kernel)
        (Segment.join 72
        (Segment.join 71
        (Segment.one GP019P071.paid410)
        (Segment.one GP019P072Done.paid410))
        (Segment.one GP019P073Done.paid410))

private theorem strip410P20 : RowDone Charts.extra .late₁ .first false 20 :=
    checkedRow 20 72 74 (by decide +kernel)
        (Segment.join 73
        (Segment.join 72
        (Segment.one GP020P072.paid410)
        (Segment.one GP020P073Done.paid410))
        (Segment.one GP020P074Done.paid410))

private theorem strip410P21 : RowDone Charts.extra .late₁ .first false 21 :=
    checkedRow 21 73 75 (by decide +kernel)
        (Segment.join 74
        (Segment.join 73
        (Segment.one GP021P073.paid410)
        (Segment.one GP021P074Done.paid410))
        (Segment.one GP021P075Done.paid410))

private theorem strip410P22 : RowDone Charts.extra .late₁ .first false 22 :=
    checkedRow 22 74 76 (by decide +kernel)
        (Segment.join 75
        (Segment.join 74
        (Segment.one GP022P074.paid410)
        (Segment.one GP022P075Done.paid410))
        (Segment.one GP022P076Done.paid410))

private theorem strip410P23 : RowDone Charts.extra .late₁ .first false 23 :=
    checkedRow 23 75 77 (by decide +kernel)
        (Segment.join 76
        (Segment.join 75
        (Segment.one GP023P075.paid410)
        (Segment.one GP023P076Done.paid410))
        (Segment.one GP023P077Done.paid410))

private theorem strip410P24 : RowDone Charts.extra .late₁ .first false 24 :=
    checkedRow 24 76 78 (by decide +kernel)
        (Segment.join 77
        (Segment.join 76
        (Segment.one GP024P076.paid410)
        (Segment.one GP024P077Done.paid410))
        (Segment.one GP024P078Done.paid410))

private theorem strip410P25 : RowDone Charts.extra .late₁ .first false 25 :=
    checkedRow 25 77 79 (by decide +kernel)
        (Segment.join 78
        (Segment.join 77
        (Segment.one GP025P077.paid410)
        (Segment.one GP025P078Done.paid410))
        (Segment.one GP025P079Done.paid410))

private theorem strip410P26 : RowDone Charts.extra .late₁ .first false 26 :=
    checkedRow 26 78 80 (by decide +kernel)
        (Segment.join 79
        (Segment.join 78
        (Segment.one GP026P078.paid410)
        (Segment.one GP026P079Done.paid410))
        (Segment.one GP026P080Done.paid410))

private theorem strip410P27 : RowDone Charts.extra .late₁ .first false 27 :=
    checkedRow 27 79 81 (by decide +kernel)
        (Segment.join 80
        (Segment.join 79
        (Segment.one GP027P079.paid410)
        (Segment.one GP027P080Done.paid410))
        (Segment.one GP027P081Done.paid410))

private theorem strip410P28 : RowDone Charts.extra .late₁ .first false 28 :=
    checkedRow 28 80 82 (by decide +kernel)
        (Segment.join 81
        (Segment.join 80
        (Segment.one GP028P080.paid410)
        (Segment.one GP028P081Done.paid410))
        (Segment.one GP028P082Done.paid410))

private theorem strip410P29 : RowDone Charts.extra .late₁ .first false 29 :=
    checkedRow 29 81 83 (by decide +kernel)
        (Segment.join 82
        (Segment.join 81
        (Segment.one GP029P081.paid410)
        (Segment.one GP029P082Done.paid410))
        (Segment.one GP029P083Done.paid410))

private theorem strip410P30 : RowDone Charts.extra .late₁ .first false 30 :=
    checkedRow 30 82 84 (by decide +kernel)
        (Segment.join 83
        (Segment.join 82
        (Segment.one GP030P082.paid410)
        (Segment.one GP030P083Done.paid410))
        (Segment.one GP030P084Done.paid410))

private theorem strip410P31 : RowDone Charts.extra .late₁ .first false 31 :=
    checkedRow 31 83 85 (by decide +kernel)
        (Segment.join 84
        (Segment.join 83
        (Segment.one GP031P083.paid410)
        (Segment.one GP031P084Done.paid410))
        (Segment.one GP031P085Done.paid410))

private theorem strip410P32 : RowDone Charts.extra .late₁ .first false 32 :=
    checkedRow 32 84 86 (by decide +kernel)
        (Segment.join 85
        (Segment.join 84
        (Segment.one GP032P084.paid410)
        (Segment.one GP032P085Done.paid410))
        (Segment.one GP032P086Done.paid410))

private theorem strip410P33 : RowDone Charts.extra .late₁ .first false 33 :=
    checkedRow 33 85 87 (by decide +kernel)
        (Segment.join 86
        (Segment.join 85
        (Segment.one GP033P085.paid410)
        (Segment.one GP033P086Done.paid410))
        (Segment.one GP033P087Done.paid410))

private theorem strip410P34 : RowDone Charts.extra .late₁ .first false 34 :=
    checkedRow 34 86 88 (by decide +kernel)
        (Segment.join 87
        (Segment.join 86
        (Segment.one GP034P086.paid410)
        (Segment.one GP034P087Done.paid410))
        (Segment.one GP034P088Done.paid410))

private theorem strip410P35 : RowDone Charts.extra .late₁ .first false 35 :=
    checkedRow 35 87 89 (by decide +kernel)
        (Segment.join 88
        (Segment.join 87
        (Segment.one GP035P087.paid410)
        (Segment.one GP035P088Done.paid410))
        (Segment.one GP035P089Done.paid410))

private theorem strip410P36 : RowDone Charts.extra .late₁ .first false 36 :=
    checkedRow 36 88 90 (by decide +kernel)
        (Segment.join 89
        (Segment.join 88
        (Segment.one GP036P088.paid410)
        (Segment.one GP036P089Done.paid410))
        (Segment.one GP036P090Done.paid410))

private theorem strip410P37 : RowDone Charts.extra .late₁ .first false 37 :=
    checkedRow 37 89 91 (by decide +kernel)
        (Segment.join 90
        (Segment.join 89
        (Segment.one GP037P089.paid410)
        (Segment.one GP037P090Done.paid410))
        (Segment.one GP037P091Done.paid410))

private theorem strip410P38 : RowDone Charts.extra .late₁ .first false 38 :=
    checkedRow 38 90 92 (by decide +kernel)
        (Segment.join 91
        (Segment.join 90
        (Segment.one GP038P090.paid410)
        (Segment.one GP038P091Done.paid410))
        (Segment.one GP038P092Done.paid410))

private theorem strip410P39 : RowDone Charts.extra .late₁ .first false 39 :=
    checkedRow 39 91 93 (by decide +kernel)
        (Segment.join 92
        (Segment.join 91
        (Segment.one GP039P091.paid410)
        (Segment.one GP039P092Done.paid410))
        (Segment.one GP039P093Done.paid410))

theorem frame410 : Complete Charts.extra .late₁ .first false :=
    checkedFrame 14 39 (by decide +kernel)
        (Segment.join 26
        (Segment.join 20
        (Segment.join 17
        (Segment.join 15
        (Segment.join 14
        (Segment.one strip410P14)
        (Segment.one strip410P15))
        (Segment.join 16
        (Segment.one strip410P16)
        (Segment.one strip410P17)))
        (Segment.join 19
        (Segment.join 18
        (Segment.one strip410P18)
        (Segment.one strip410P19))
        (Segment.one strip410P20)))
        (Segment.join 23
        (Segment.join 22
        (Segment.join 21
        (Segment.one strip410P21)
        (Segment.one strip410P22))
        (Segment.one strip410P23))
        (Segment.join 25
        (Segment.join 24
        (Segment.one strip410P24)
        (Segment.one strip410P25))
        (Segment.one strip410P26))))
        (Segment.join 33
        (Segment.join 30
        (Segment.join 28
        (Segment.join 27
        (Segment.one strip410P27)
        (Segment.one strip410P28))
        (Segment.join 29
        (Segment.one strip410P29)
        (Segment.one strip410P30)))
        (Segment.join 32
        (Segment.join 31
        (Segment.one strip410P31)
        (Segment.one strip410P32))
        (Segment.one strip410P33)))
        (Segment.join 36
        (Segment.join 35
        (Segment.join 34
        (Segment.one strip410P34)
        (Segment.one strip410P35))
        (Segment.one strip410P36))
        (Segment.join 38
        (Segment.join 37
        (Segment.one strip410P37)
        (Segment.one strip410P38))
        (Segment.one strip410P39)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F410
