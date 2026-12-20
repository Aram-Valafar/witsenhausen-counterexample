import Discharge.CalEarly.Block
import Discharge.CalEarly.P3Z33B0
import Discharge.CalEarly.P3Z33B1
import Discharge.CalEarly.P3Z33P0
import Discharge.CalEarly.P3Z33P1
import Discharge.CalEarly.P3Z33P2
import Discharge.CalEarly.P3Z33P3
import Discharge.CalEarly.P3Z33P4
import Discharge.CalEarly.P3Z33P5
import Discharge.CalEarly.P3Z33P6
import Discharge.CalEarly.P3Z33P7
import Discharge.CalEarly.P3Z33P8
import Discharge.CalEarly.P3Z33P9
import Discharge.CalEarly.P3Z33P10
import Discharge.CalEarly.P3Z33P11
import Discharge.CalEarly.P3Z33P12
import Discharge.CalEarly.P3Z33P13
import Discharge.CalEarly.P3Z33P14
import Discharge.CalEarly.P3Z33P15
import Discharge.CalEarly.P3Z33N0
import Discharge.CalEarly.P3Z33N1
import Discharge.CalEarly.P3Z33N2
import Discharge.CalEarly.P3Z33N3
import Discharge.CalEarly.P3Z33N4
import Discharge.CalEarly.P3Z33N5
import Discharge.CalEarly.P3Z33N6
import Discharge.CalEarly.P3Z33N7

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z33Ok

open CalLinksKernel P3Z33D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P3Z33P0.binP0, P3Z33P0.binP1, P3Z33P1.binP2, P3Z33P1.binP3, P3Z33P2.binP4,
    P3Z33P2.binP5, P3Z33P3.binP6, P3Z33P3.binP7, P3Z33P4.binP8, P3Z33P4.binP9,
    P3Z33P5.binP10, P3Z33P5.binP11, P3Z33P6.binP12, P3Z33P6.binP13, P3Z33P7.binP14,
    P3Z33P7.binP15, P3Z33P8.binP16, P3Z33P8.binP17, P3Z33P9.binP18, P3Z33P9.binP19,
    P3Z33P10.binP20, P3Z33P10.binP21, P3Z33P11.binP22, P3Z33P11.binP23, P3Z33P12.binP24,
    P3Z33P12.binP25, P3Z33P13.binP26, P3Z33P13.binP27, P3Z33P14.binP28, P3Z33P14.binP29,
    P3Z33P15.binP30, P3Z33P15.binP31]

private theorem posAligned : Aligned bands false 4294967296 0 pos :=
    ⟨P3Z33P0.holdsP0, rfl, rfl, P3Z33P0.holdsP1, rfl, rfl, P3Z33P1.holdsP2, rfl, rfl,
     P3Z33P1.holdsP3, rfl, rfl, P3Z33P2.holdsP4, rfl, rfl, P3Z33P2.holdsP5, rfl, rfl,
     P3Z33P3.holdsP6, rfl, rfl, P3Z33P3.holdsP7, rfl, rfl, P3Z33P4.holdsP8, rfl, rfl,
     P3Z33P4.holdsP9, rfl, rfl, P3Z33P5.holdsP10, rfl, rfl, P3Z33P5.holdsP11, rfl, rfl,
     P3Z33P6.holdsP12, rfl, rfl, P3Z33P6.holdsP13, rfl, rfl, P3Z33P7.holdsP14, rfl, rfl,
     P3Z33P7.holdsP15, rfl, rfl, P3Z33P8.holdsP16, rfl, rfl, P3Z33P8.holdsP17, rfl, rfl,
     P3Z33P9.holdsP18, rfl, rfl, P3Z33P9.holdsP19, rfl, rfl, P3Z33P10.holdsP20, rfl, rfl,
     P3Z33P10.holdsP21, rfl, rfl, P3Z33P11.holdsP22, rfl, rfl, P3Z33P11.holdsP23, rfl, rfl,
     P3Z33P12.holdsP24, rfl, rfl, P3Z33P12.holdsP25, rfl, rfl, P3Z33P13.holdsP26, rfl, rfl,
     P3Z33P13.holdsP27, rfl, rfl, P3Z33P14.holdsP28, rfl, rfl, P3Z33P14.holdsP29, rfl, rfl,
     P3Z33P15.holdsP30, rfl, rfl, P3Z33P15.holdsP31, rfl, rfl, trivial⟩

private theorem posOk : side 3 false 4294967296 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P3Z33N0.binN0, P3Z33N0.binN1, P3Z33N1.binN2, P3Z33N1.binN3, P3Z33N2.binN4,
    P3Z33N2.binN5, P3Z33N3.binN6, P3Z33N3.binN7, P3Z33N4.binN8, P3Z33N4.binN9,
    P3Z33N5.binN10, P3Z33N5.binN11, P3Z33N6.binN12, P3Z33N6.binN13, P3Z33N7.binN14,
    P3Z33N7.binN15]

private theorem negAligned : Aligned bands true 8589934592 0 neg :=
    ⟨P3Z33N0.holdsN0, rfl, rfl, P3Z33N0.holdsN1, rfl, rfl, P3Z33N1.holdsN2, rfl, rfl,
     P3Z33N1.holdsN3, rfl, rfl, P3Z33N2.holdsN4, rfl, rfl, P3Z33N2.holdsN5, rfl, rfl,
     P3Z33N3.holdsN6, rfl, rfl, P3Z33N3.holdsN7, rfl, rfl, P3Z33N4.holdsN8, rfl, rfl,
     P3Z33N4.holdsN9, rfl, rfl, P3Z33N5.holdsN10, rfl, rfl, P3Z33N5.holdsN11, rfl, rfl,
     P3Z33N6.holdsN12, rfl, rfl, P3Z33N6.holdsN13, rfl, rfl, P3Z33N7.holdsN14, rfl, rfl,
     P3Z33N7.holdsN15, rfl, rfl, trivial⟩

private theorem negOk : side 3 true 8589934592 neg = true := by
    decide +kernel

theorem block_ok : Block 3 ⟨true,451585132837⟩ ⟨true,431950996626⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,441768064732⟩)
        (pos := pos) (neg := neg)
        (rp := 4294967296) (rn := 8589934592)
        P3Z33B0.enclosed P3Z33B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z33Ok
