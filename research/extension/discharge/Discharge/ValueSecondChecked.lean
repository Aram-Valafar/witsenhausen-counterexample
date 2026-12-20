import Discharge.ValueSecondMatrix.R0
import Discharge.ValueSecondMatrix.R1
import Discharge.ValueSecondMatrix.R2
import Discharge.ValueSecondMatrix.R3
import Discharge.ValueSecondMatrix.R4
import Discharge.ValueSecondMatrix.R5
import Discharge.ValueSecondMatrix.R6
import Discharge.ValueSecondMatrix.R7
import Discharge.ValueSecondMatrix.R8
import Discharge.ValueSecondMatrix.R9
import Discharge.ValueSecondMatrix.R10
import Discharge.ValueSecondMatrix.R11
import Discharge.ValueSecondMatrix.R12
import Discharge.ValueSecondMatrix.R13
import Discharge.ValueSecondMatrix.R14
import Discharge.ValueSecondMatrix.R15
import Discharge.ValueSecondMatrix.R16
import Discharge.ValueSecondMatrix.R17
import Discharge.ValueSecondMatrix.R18
import Discharge.ValueSecondMatrix.R19
import Discharge.ValueSecondMatrix.R20
import Discharge.ValueSecondMatrix.R21
import Discharge.ValueSecondMatrix.R22
import Discharge.ValueSecondMatrix.R23
import Discharge.ValueSecondMatrix.R24
import Discharge.ValueSecondMatrix.R25
import Discharge.ValueSecondMatrix.R26
import Discharge.ValueSecondMatrix.R27
import Discharge.ValueSecondMatrix.R28
import Discharge.ValueSecondMatrix.R29
import Discharge.ValueSecondMatrix.R30
import Discharge.ValueSecondMatrix.R31
import Discharge.ValueSecondMatrix.R32
import Discharge.ValueSecondMatrix.R33
import Discharge.ValueSecondMatrix.R34
import Discharge.ValueSecondMatrix.R35
import Discharge.ValueSecondMatrix.R36
import Discharge.ValueSecondMatrix.R37
import Discharge.ValueSecondMatrix.R38
import Discharge.ValueSecondMatrix.R39
import Discharge.ValueSecondMatrix.R40
import Discharge.ValueSecondMatrix.R41
import Discharge.ValueSecondMatrix.R42
import Discharge.ValueSecondMatrix.R43
import Discharge.ValueSecondMatrix.R44
import Discharge.ValueSecondMatrix.R45
import Discharge.ValueSecondMatrix.R46
import Discharge.ValueSecondMatrix.R47
import Discharge.ValueSecondMatrix.R48
import Discharge.ValueSecondMatrix.R49
import Discharge.ValueSecondMatrix.R50
import Discharge.ValueSecondMatrix.R51
import Discharge.ValueSecondMatrix.R52
import Discharge.ValueSecondMatrix.R53
import Discharge.ValueSecondMatrix.R54
import Discharge.ValueSecondMatrix.R55
import Discharge.ValueSecondMatrix.R56
import Discharge.ValueSecondMatrix.R57
import Discharge.ValueSecondMatrix.R58
import Discharge.ValueSecondMatrix.R59
import Discharge.ValueSecondMatrix.R60
import Discharge.ValueSecondMatrix.R61
import Discharge.ValueSecondMatrix.R62
import Discharge.ValueSecondMatrix.R63
import Discharge.ValueSecondMatrix.R64
import Discharge.ValueSecondMatrix.R65
import Discharge.ValueSecondMatrix.R66
import Discharge.ValueSecondMatrix.R67
import Discharge.ValueSecondMatrix.R68
import Discharge.ValueSecondMatrix.R69
import Discharge.ValueSecondMatrix.R70
import Discharge.ValueSecondMatrix.R71
import Discharge.ValueSecondMatrix.R72
import Discharge.ValueSecondMatrix.R73
import Discharge.ValueSecondMatrix.R74
import Discharge.ValueSecondMatrix.R75
import Discharge.ValueSecondMatrix.R76
import Discharge.ValueSecondMatrix.R77
import Discharge.ValueSecondMatrix.R78
import Discharge.ValueSecondMatrix.R79
import Discharge.ValueSecondMatrix.R80
import Discharge.ValueSecondMatrix.R81
import Discharge.ValueSecondMatrix.R82
import Discharge.ValueSecondMatrix.R83
import Discharge.ValueSecondMatrix.R84
import Discharge.ValueSecondMatrix.R85
import Discharge.ValueSecondReceiver

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR

open ValueSecondGrid

set_option maxHeartbeats 2000000

theorem grid : Verified := by
    intro q
    fin_cases q
    · exact R0.grid
    · exact R1.grid
    · exact R2.grid
    · exact R3.grid
    · exact R4.grid
    · exact R5.grid
    · exact R6.grid
    · exact R7.grid
    · exact R8.grid
    · exact R9.grid
    · exact R10.grid
    · exact R11.grid
    · exact R12.grid
    · exact R13.grid
    · exact R14.grid
    · exact R15.grid
    · exact R16.grid
    · exact R17.grid
    · exact R18.grid
    · exact R19.grid
    · exact R20.grid
    · exact R21.grid
    · exact R22.grid
    · exact R23.grid
    · exact R24.grid
    · exact R25.grid
    · exact R26.grid
    · exact R27.grid
    · exact R28.grid
    · exact R29.grid
    · exact R30.grid
    · exact R31.grid
    · exact R32.grid
    · exact R33.grid
    · exact R34.grid
    · exact R35.grid
    · exact R36.grid
    · exact R37.grid
    · exact R38.grid
    · exact R39.grid
    · exact R40.grid
    · exact R41.grid
    · exact R42.grid
    · exact R43.grid
    · exact R44.grid
    · exact R45.grid
    · exact R46.grid
    · exact R47.grid
    · exact R48.grid
    · exact R49.grid
    · exact R50.grid
    · exact R51.grid
    · exact R52.grid
    · exact R53.grid
    · exact R54.grid
    · exact R55.grid
    · exact R56.grid
    · exact R57.grid
    · exact R58.grid
    · exact R59.grid
    · exact R60.grid
    · exact R61.grid
    · exact R62.grid
    · exact R63.grid
    · exact R64.grid
    · exact R65.grid
    · exact R66.grid
    · exact R67.grid
    · exact R68.grid
    · exact R69.grid
    · exact R70.grid
    · exact R71.grid
    · exact R72.grid
    · exact R73.grid
    · exact R74.grid
    · exact R75.grid
    · exact R76.grid
    · exact R77.grid
    · exact R78.grid
    · exact R79.grid
    · exact R80.grid
    · exact R81.grid
    · exact R82.grid
    · exact R83.grid
    · exact R84.grid
    · exact R85.grid

theorem series : ∀ q : Fin 86, chunk q = receipt q := by
    intro q
    fin_cases q
    · exact R0.series
    · exact R1.series
    · exact R2.series
    · exact R3.series
    · exact R4.series
    · exact R5.series
    · exact R6.series
    · exact R7.series
    · exact R8.series
    · exact R9.series
    · exact R10.series
    · exact R11.series
    · exact R12.series
    · exact R13.series
    · exact R14.series
    · exact R15.series
    · exact R16.series
    · exact R17.series
    · exact R18.series
    · exact R19.series
    · exact R20.series
    · exact R21.series
    · exact R22.series
    · exact R23.series
    · exact R24.series
    · exact R25.series
    · exact R26.series
    · exact R27.series
    · exact R28.series
    · exact R29.series
    · exact R30.series
    · exact R31.series
    · exact R32.series
    · exact R33.series
    · exact R34.series
    · exact R35.series
    · exact R36.series
    · exact R37.series
    · exact R38.series
    · exact R39.series
    · exact R40.series
    · exact R41.series
    · exact R42.series
    · exact R43.series
    · exact R44.series
    · exact R45.series
    · exact R46.series
    · exact R47.series
    · exact R48.series
    · exact R49.series
    · exact R50.series
    · exact R51.series
    · exact R52.series
    · exact R53.series
    · exact R54.series
    · exact R55.series
    · exact R56.series
    · exact R57.series
    · exact R58.series
    · exact R59.series
    · exact R60.series
    · exact R61.series
    · exact R62.series
    · exact R63.series
    · exact R64.series
    · exact R65.series
    · exact R66.series
    · exact R67.series
    · exact R68.series
    · exact R69.series
    · exact R70.series
    · exact R71.series
    · exact R72.series
    · exact R73.series
    · exact R74.series
    · exact R75.series
    · exact R76.series
    · exact R77.series
    · exact R78.series
    · exact R79.series
    · exact R80.series
    · exact R81.series
    · exact R82.series
    · exact R83.series
    · exact R84.series
    · exact R85.series

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR
