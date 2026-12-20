import Discharge.ShapeCert.Income.GN035P017S00
import Discharge.ShapeCert.Income.GN035P017S01
import Discharge.ShapeCert.Income.GN035P017S02
import Discharge.ShapeCert.Income.GN035P017S03

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P017Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-35) 17 :=
    GN035P017S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 17 :=
    (Slice.join (-36177)
        (Slice.join (-36273)
        (Slice.join (-36329)
        GN035P017S00.range300_0
        (Slice.join (-36301)
        GN035P017S00.range300_1
        GN035P017S00.range300_2))
        (Slice.join (-36245)
        GN035P017S00.range300_3
        (Slice.join (-36213)
        GN035P017S00.range300_4
        GN035P017S01.range300_5)))
        (Slice.join (-36049)
        (Slice.join (-36141)
        GN035P017S01.range300_6
        (Slice.join (-36097)
        GN035P017S01.range300_7
        GN035P017S01.range300_8))
        (Slice.join (-35989)
        GN035P017S01.range300_9
        (Slice.join (-35901)
        GN035P017S02.range300_10
        GN035P017S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 17 :=
    (Slice.join (-36197)
        (Slice.join (-36301)
        GN035P017S02.range400_0
        (Slice.join (-36249)
        GN035P017S02.range400_1
        GN035P017S02.range400_2))
        (Slice.join (-36137)
        GN035P017S02.range400_3
        (Slice.join (-36049)
        GN035P017S03.range400_4
        GN035P017S03.range400_5)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P017Done
