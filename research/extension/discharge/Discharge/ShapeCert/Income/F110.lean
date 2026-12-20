import Discharge.ShapeCert.Income.GN013P040Done
import Discharge.ShapeCert.Income.GN013P041
import Discharge.ShapeCert.Income.GN012P040
import Discharge.ShapeCert.Income.GN012P041Done
import Discharge.ShapeCert.Income.GN012P042
import Discharge.ShapeCert.Income.GN011P041
import Discharge.ShapeCert.Income.GN011P042Done
import Discharge.ShapeCert.Income.GN011P043
import Discharge.ShapeCert.Income.GN010P042
import Discharge.ShapeCert.Income.GN010P043Done
import Discharge.ShapeCert.Income.GN010P044
import Discharge.ShapeCert.Income.GN009P043
import Discharge.ShapeCert.Income.GN009P044Done
import Discharge.ShapeCert.Income.GN009P045
import Discharge.ShapeCert.Income.GN008P044
import Discharge.ShapeCert.Income.GN008P045Done
import Discharge.ShapeCert.Income.GN008P046
import Discharge.ShapeCert.Income.GN007P045
import Discharge.ShapeCert.Income.GN007P046Done
import Discharge.ShapeCert.Income.GN007P047
import Discharge.ShapeCert.Income.GN006P046
import Discharge.ShapeCert.Income.GN006P047Done
import Discharge.ShapeCert.Income.GN006P048
import Discharge.ShapeCert.Income.GN005P047
import Discharge.ShapeCert.Income.GN005P048Done
import Discharge.ShapeCert.Income.GN005P049
import Discharge.ShapeCert.Income.GN004P048
import Discharge.ShapeCert.Income.GN004P049Done
import Discharge.ShapeCert.Income.GN004P050
import Discharge.ShapeCert.Income.GN003P049
import Discharge.ShapeCert.Income.GN003P050Done
import Discharge.ShapeCert.Income.GN003P051
import Discharge.ShapeCert.Income.GN002P050
import Discharge.ShapeCert.Income.GN002P051Done
import Discharge.ShapeCert.Income.GN002P052
import Discharge.ShapeCert.Income.GN001P051
import Discharge.ShapeCert.Income.GN001P052Done
import Discharge.ShapeCert.Income.GN001P053
import Discharge.ShapeCert.Income.GP000P052
import Discharge.ShapeCert.Income.GP000P053Done
import Discharge.ShapeCert.Income.GP000P054
import Discharge.ShapeCert.Income.GP001P053
import Discharge.ShapeCert.Income.GP001P054Done
import Discharge.ShapeCert.Income.GP001P055
import Discharge.ShapeCert.Income.GP002P054
import Discharge.ShapeCert.Income.GP002P055Done
import Discharge.ShapeCert.Income.GP002P056
import Discharge.ShapeCert.Income.GP003P055
import Discharge.ShapeCert.Income.GP003P056Done
import Discharge.ShapeCert.Income.GP003P057
import Discharge.ShapeCert.Income.GP004P056
import Discharge.ShapeCert.Income.GP004P057Done
import Discharge.ShapeCert.Income.GP004P058
import Discharge.ShapeCert.Income.GP005P057
import Discharge.ShapeCert.Income.GP005P058Done
import Discharge.ShapeCert.Income.GP005P059
import Discharge.ShapeCert.Income.GP006P058
import Discharge.ShapeCert.Income.GP006P059Done
import Discharge.ShapeCert.Income.GP006P060
import Discharge.ShapeCert.Income.GP007P059
import Discharge.ShapeCert.Income.GP007P060Done
import Discharge.ShapeCert.Income.GP007P061
import Discharge.ShapeCert.Income.GP008P060
import Discharge.ShapeCert.Income.GP008P061Done
import Discharge.ShapeCert.Income.GP008P062
import Discharge.ShapeCert.Income.GP009P061
import Discharge.ShapeCert.Income.GP009P062Done
import Discharge.ShapeCert.Income.GP009P063
import Discharge.ShapeCert.Income.GP010P062
import Discharge.ShapeCert.Income.GP010P063Done
import Discharge.ShapeCert.Income.GP010P064
import Discharge.ShapeCert.Income.GP011P063
import Discharge.ShapeCert.Income.GP011P064Done
import Discharge.ShapeCert.Income.GP011P065
import Discharge.ShapeCert.Income.GP012P064
import Discharge.ShapeCert.Income.GP012P065Done
import Discharge.ShapeCert.Income.GP012P066
import Discharge.ShapeCert.Income.GP013P065
import Discharge.ShapeCert.Income.GP013P066Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F110

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip110N13 : RowDone Charts.extra .split₂ .first false (-13) :=
    checkedRow (-13) 40 41 (by decide +kernel)
        (Segment.join 40
        (Segment.one GN013P040Done.paid110)
        (Segment.one GN013P041.paid110))

private theorem strip110N12 : RowDone Charts.extra .split₂ .first false (-12) :=
    checkedRow (-12) 40 42 (by decide +kernel)
        (Segment.join 41
        (Segment.join 40
        (Segment.one GN012P040.paid110)
        (Segment.one GN012P041Done.paid110))
        (Segment.one GN012P042.paid110))

private theorem strip110N11 : RowDone Charts.extra .split₂ .first false (-11) :=
    checkedRow (-11) 41 43 (by decide +kernel)
        (Segment.join 42
        (Segment.join 41
        (Segment.one GN011P041.paid110)
        (Segment.one GN011P042Done.paid110))
        (Segment.one GN011P043.paid110))

private theorem strip110N10 : RowDone Charts.extra .split₂ .first false (-10) :=
    checkedRow (-10) 42 44 (by decide +kernel)
        (Segment.join 43
        (Segment.join 42
        (Segment.one GN010P042.paid110)
        (Segment.one GN010P043Done.paid110))
        (Segment.one GN010P044.paid110))

private theorem strip110N9 : RowDone Charts.extra .split₂ .first false (-9) :=
    checkedRow (-9) 43 45 (by decide +kernel)
        (Segment.join 44
        (Segment.join 43
        (Segment.one GN009P043.paid110)
        (Segment.one GN009P044Done.paid110))
        (Segment.one GN009P045.paid110))

private theorem strip110N8 : RowDone Charts.extra .split₂ .first false (-8) :=
    checkedRow (-8) 44 46 (by decide +kernel)
        (Segment.join 45
        (Segment.join 44
        (Segment.one GN008P044.paid110)
        (Segment.one GN008P045Done.paid110))
        (Segment.one GN008P046.paid110))

private theorem strip110N7 : RowDone Charts.extra .split₂ .first false (-7) :=
    checkedRow (-7) 45 47 (by decide +kernel)
        (Segment.join 46
        (Segment.join 45
        (Segment.one GN007P045.paid110)
        (Segment.one GN007P046Done.paid110))
        (Segment.one GN007P047.paid110))

private theorem strip110N6 : RowDone Charts.extra .split₂ .first false (-6) :=
    checkedRow (-6) 46 48 (by decide +kernel)
        (Segment.join 47
        (Segment.join 46
        (Segment.one GN006P046.paid110)
        (Segment.one GN006P047Done.paid110))
        (Segment.one GN006P048.paid110))

private theorem strip110N5 : RowDone Charts.extra .split₂ .first false (-5) :=
    checkedRow (-5) 47 49 (by decide +kernel)
        (Segment.join 48
        (Segment.join 47
        (Segment.one GN005P047.paid110)
        (Segment.one GN005P048Done.paid110))
        (Segment.one GN005P049.paid110))

private theorem strip110N4 : RowDone Charts.extra .split₂ .first false (-4) :=
    checkedRow (-4) 48 50 (by decide +kernel)
        (Segment.join 49
        (Segment.join 48
        (Segment.one GN004P048.paid110)
        (Segment.one GN004P049Done.paid110))
        (Segment.one GN004P050.paid110))

private theorem strip110N3 : RowDone Charts.extra .split₂ .first false (-3) :=
    checkedRow (-3) 49 51 (by decide +kernel)
        (Segment.join 50
        (Segment.join 49
        (Segment.one GN003P049.paid110)
        (Segment.one GN003P050Done.paid110))
        (Segment.one GN003P051.paid110))

private theorem strip110N2 : RowDone Charts.extra .split₂ .first false (-2) :=
    checkedRow (-2) 50 52 (by decide +kernel)
        (Segment.join 51
        (Segment.join 50
        (Segment.one GN002P050.paid110)
        (Segment.one GN002P051Done.paid110))
        (Segment.one GN002P052.paid110))

private theorem strip110N1 : RowDone Charts.extra .split₂ .first false (-1) :=
    checkedRow (-1) 51 53 (by decide +kernel)
        (Segment.join 52
        (Segment.join 51
        (Segment.one GN001P051.paid110)
        (Segment.one GN001P052Done.paid110))
        (Segment.one GN001P053.paid110))

private theorem strip110P0 : RowDone Charts.extra .split₂ .first false 0 :=
    checkedRow 0 52 54 (by decide +kernel)
        (Segment.join 53
        (Segment.join 52
        (Segment.one GP000P052.paid110)
        (Segment.one GP000P053Done.paid110))
        (Segment.one GP000P054.paid110))

private theorem strip110P1 : RowDone Charts.extra .split₂ .first false 1 :=
    checkedRow 1 53 55 (by decide +kernel)
        (Segment.join 54
        (Segment.join 53
        (Segment.one GP001P053.paid110)
        (Segment.one GP001P054Done.paid110))
        (Segment.one GP001P055.paid110))

private theorem strip110P2 : RowDone Charts.extra .split₂ .first false 2 :=
    checkedRow 2 54 56 (by decide +kernel)
        (Segment.join 55
        (Segment.join 54
        (Segment.one GP002P054.paid110)
        (Segment.one GP002P055Done.paid110))
        (Segment.one GP002P056.paid110))

private theorem strip110P3 : RowDone Charts.extra .split₂ .first false 3 :=
    checkedRow 3 55 57 (by decide +kernel)
        (Segment.join 56
        (Segment.join 55
        (Segment.one GP003P055.paid110)
        (Segment.one GP003P056Done.paid110))
        (Segment.one GP003P057.paid110))

private theorem strip110P4 : RowDone Charts.extra .split₂ .first false 4 :=
    checkedRow 4 56 58 (by decide +kernel)
        (Segment.join 57
        (Segment.join 56
        (Segment.one GP004P056.paid110)
        (Segment.one GP004P057Done.paid110))
        (Segment.one GP004P058.paid110))

private theorem strip110P5 : RowDone Charts.extra .split₂ .first false 5 :=
    checkedRow 5 57 59 (by decide +kernel)
        (Segment.join 58
        (Segment.join 57
        (Segment.one GP005P057.paid110)
        (Segment.one GP005P058Done.paid110))
        (Segment.one GP005P059.paid110))

private theorem strip110P6 : RowDone Charts.extra .split₂ .first false 6 :=
    checkedRow 6 58 60 (by decide +kernel)
        (Segment.join 59
        (Segment.join 58
        (Segment.one GP006P058.paid110)
        (Segment.one GP006P059Done.paid110))
        (Segment.one GP006P060.paid110))

private theorem strip110P7 : RowDone Charts.extra .split₂ .first false 7 :=
    checkedRow 7 59 61 (by decide +kernel)
        (Segment.join 60
        (Segment.join 59
        (Segment.one GP007P059.paid110)
        (Segment.one GP007P060Done.paid110))
        (Segment.one GP007P061.paid110))

private theorem strip110P8 : RowDone Charts.extra .split₂ .first false 8 :=
    checkedRow 8 60 62 (by decide +kernel)
        (Segment.join 61
        (Segment.join 60
        (Segment.one GP008P060.paid110)
        (Segment.one GP008P061Done.paid110))
        (Segment.one GP008P062.paid110))

private theorem strip110P9 : RowDone Charts.extra .split₂ .first false 9 :=
    checkedRow 9 61 63 (by decide +kernel)
        (Segment.join 62
        (Segment.join 61
        (Segment.one GP009P061.paid110)
        (Segment.one GP009P062Done.paid110))
        (Segment.one GP009P063.paid110))

private theorem strip110P10 : RowDone Charts.extra .split₂ .first false 10 :=
    checkedRow 10 62 64 (by decide +kernel)
        (Segment.join 63
        (Segment.join 62
        (Segment.one GP010P062.paid110)
        (Segment.one GP010P063Done.paid110))
        (Segment.one GP010P064.paid110))

private theorem strip110P11 : RowDone Charts.extra .split₂ .first false 11 :=
    checkedRow 11 63 65 (by decide +kernel)
        (Segment.join 64
        (Segment.join 63
        (Segment.one GP011P063.paid110)
        (Segment.one GP011P064Done.paid110))
        (Segment.one GP011P065.paid110))

private theorem strip110P12 : RowDone Charts.extra .split₂ .first false 12 :=
    checkedRow 12 64 66 (by decide +kernel)
        (Segment.join 65
        (Segment.join 64
        (Segment.one GP012P064.paid110)
        (Segment.one GP012P065Done.paid110))
        (Segment.one GP012P066.paid110))

private theorem strip110P13 : RowDone Charts.extra .split₂ .first false 13 :=
    checkedRow 13 65 66 (by decide +kernel)
        (Segment.join 65
        (Segment.one GP013P065.paid110)
        (Segment.one GP013P066Done.paid110))

theorem frame110 : Complete Charts.extra .split₂ .first false :=
    checkedFrame (-13) 13 (by decide +kernel)
        (Segment.join 0
        (Segment.join (-7)
        (Segment.join (-10)
        (Segment.join (-12)
        (Segment.join (-13)
        (Segment.one strip110N13)
        (Segment.one strip110N12))
        (Segment.join (-11)
        (Segment.one strip110N11)
        (Segment.one strip110N10)))
        (Segment.join (-8)
        (Segment.join (-9)
        (Segment.one strip110N9)
        (Segment.one strip110N8))
        (Segment.one strip110N7)))
        (Segment.join (-3)
        (Segment.join (-5)
        (Segment.join (-6)
        (Segment.one strip110N6)
        (Segment.one strip110N5))
        (Segment.join (-4)
        (Segment.one strip110N4)
        (Segment.one strip110N3)))
        (Segment.join (-1)
        (Segment.join (-2)
        (Segment.one strip110N2)
        (Segment.one strip110N1))
        (Segment.one strip110P0))))
        (Segment.join 7
        (Segment.join 4
        (Segment.join 2
        (Segment.join 1
        (Segment.one strip110P1)
        (Segment.one strip110P2))
        (Segment.join 3
        (Segment.one strip110P3)
        (Segment.one strip110P4)))
        (Segment.join 6
        (Segment.join 5
        (Segment.one strip110P5)
        (Segment.one strip110P6))
        (Segment.one strip110P7)))
        (Segment.join 10
        (Segment.join 9
        (Segment.join 8
        (Segment.one strip110P8)
        (Segment.one strip110P9))
        (Segment.one strip110P10))
        (Segment.join 12
        (Segment.join 11
        (Segment.one strip110P11)
        (Segment.one strip110P12))
        (Segment.one strip110P13)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F110
