import Discharge.CalEarly.Block
import Discharge.CalEarly.P3Z75B0
import Discharge.CalEarly.P3Z75B1
import Discharge.CalEarly.P3Z75P0
import Discharge.CalEarly.P3Z75P1
import Discharge.CalEarly.P3Z75P2
import Discharge.CalEarly.P3Z75P3
import Discharge.CalEarly.P3Z75P4
import Discharge.CalEarly.P3Z75P5
import Discharge.CalEarly.P3Z75P6
import Discharge.CalEarly.P3Z75P7
import Discharge.CalEarly.P3Z75P8
import Discharge.CalEarly.P3Z75P9
import Discharge.CalEarly.P3Z75P10
import Discharge.CalEarly.P3Z75P11
import Discharge.CalEarly.P3Z75P12
import Discharge.CalEarly.P3Z75P13
import Discharge.CalEarly.P3Z75P14
import Discharge.CalEarly.P3Z75P15
import Discharge.CalEarly.P3Z75N0
import Discharge.CalEarly.P3Z75N1
import Discharge.CalEarly.P3Z75N2
import Discharge.CalEarly.P3Z75N3
import Discharge.CalEarly.P3Z75N4
import Discharge.CalEarly.P3Z75N5
import Discharge.CalEarly.P3Z75N6
import Discharge.CalEarly.P3Z75N7

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z75Ok

open CalLinksKernel P3Z75D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P3Z75P0.binP0, P3Z75P0.binP1, P3Z75P1.binP2, P3Z75P1.binP3, P3Z75P2.binP4,
    P3Z75P2.binP5, P3Z75P3.binP6, P3Z75P3.binP7, P3Z75P4.binP8, P3Z75P4.binP9,
    P3Z75P5.binP10, P3Z75P5.binP11, P3Z75P6.binP12, P3Z75P6.binP13, P3Z75P7.binP14,
    P3Z75P7.binP15, P3Z75P8.binP16, P3Z75P8.binP17, P3Z75P9.binP18, P3Z75P9.binP19,
    P3Z75P10.binP20, P3Z75P10.binP21, P3Z75P11.binP22, P3Z75P11.binP23, P3Z75P12.binP24,
    P3Z75P12.binP25, P3Z75P13.binP26, P3Z75P13.binP27, P3Z75P14.binP28, P3Z75P14.binP29,
    P3Z75P15.binP30, P3Z75P15.binP31]

private theorem posAligned : Aligned bands false 4294967296 0 pos :=
    ⟨P3Z75P0.holdsP0, rfl, rfl, P3Z75P0.holdsP1, rfl, rfl, P3Z75P1.holdsP2, rfl, rfl,
     P3Z75P1.holdsP3, rfl, rfl, P3Z75P2.holdsP4, rfl, rfl, P3Z75P2.holdsP5, rfl, rfl,
     P3Z75P3.holdsP6, rfl, rfl, P3Z75P3.holdsP7, rfl, rfl, P3Z75P4.holdsP8, rfl, rfl,
     P3Z75P4.holdsP9, rfl, rfl, P3Z75P5.holdsP10, rfl, rfl, P3Z75P5.holdsP11, rfl, rfl,
     P3Z75P6.holdsP12, rfl, rfl, P3Z75P6.holdsP13, rfl, rfl, P3Z75P7.holdsP14, rfl, rfl,
     P3Z75P7.holdsP15, rfl, rfl, P3Z75P8.holdsP16, rfl, rfl, P3Z75P8.holdsP17, rfl, rfl,
     P3Z75P9.holdsP18, rfl, rfl, P3Z75P9.holdsP19, rfl, rfl, P3Z75P10.holdsP20, rfl, rfl,
     P3Z75P10.holdsP21, rfl, rfl, P3Z75P11.holdsP22, rfl, rfl, P3Z75P11.holdsP23, rfl, rfl,
     P3Z75P12.holdsP24, rfl, rfl, P3Z75P12.holdsP25, rfl, rfl, P3Z75P13.holdsP26, rfl, rfl,
     P3Z75P13.holdsP27, rfl, rfl, P3Z75P14.holdsP28, rfl, rfl, P3Z75P14.holdsP29, rfl, rfl,
     P3Z75P15.holdsP30, rfl, rfl, P3Z75P15.holdsP31, rfl, rfl, trivial⟩

private theorem posOk : side 3 false 4294967296 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P3Z75N0.binN0, P3Z75N0.binN1, P3Z75N1.binN2, P3Z75N1.binN3, P3Z75N2.binN4,
    P3Z75N2.binN5, P3Z75N3.binN6, P3Z75N3.binN7, P3Z75N4.binN8, P3Z75N4.binN9,
    P3Z75N5.binN10, P3Z75N5.binN11, P3Z75N6.binN12, P3Z75N6.binN13, P3Z75N7.binN14,
    P3Z75N7.binN15]

private theorem negAligned : Aligned bands true 8589934592 0 neg :=
    ⟨P3Z75N0.holdsN0, rfl, rfl, P3Z75N0.holdsN1, rfl, rfl, P3Z75N1.holdsN2, rfl, rfl,
     P3Z75N1.holdsN3, rfl, rfl, P3Z75N2.holdsN4, rfl, rfl, P3Z75N2.holdsN5, rfl, rfl,
     P3Z75N3.holdsN6, rfl, rfl, P3Z75N3.holdsN7, rfl, rfl, P3Z75N4.holdsN8, rfl, rfl,
     P3Z75N4.holdsN9, rfl, rfl, P3Z75N5.holdsN10, rfl, rfl, P3Z75N5.holdsN11, rfl, rfl,
     P3Z75N6.holdsN12, rfl, rfl, P3Z75N6.holdsN13, rfl, rfl, P3Z75N7.holdsN14, rfl, rfl,
     P3Z75N7.holdsN15, rfl, rfl, trivial⟩

private theorem negOk : side 3 true 8589934592 neg = true := by
    decide +kernel

theorem block_ok : Block 3 ⟨false,373048587995⟩ ⟨false,392682724206⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,382865656100⟩)
        (pos := pos) (neg := neg)
        (rp := 4294967296) (rn := 8589934592)
        P3Z75B0.enclosed P3Z75B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z75Ok
