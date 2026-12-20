import Discharge.CalEarly.Block
import Discharge.CalEarly.P3Z95B0
import Discharge.CalEarly.P3Z95B1
import Discharge.CalEarly.P3Z95P0
import Discharge.CalEarly.P3Z95P1
import Discharge.CalEarly.P3Z95P2
import Discharge.CalEarly.P3Z95P3
import Discharge.CalEarly.P3Z95P4
import Discharge.CalEarly.P3Z95P5
import Discharge.CalEarly.P3Z95P6
import Discharge.CalEarly.P3Z95P7
import Discharge.CalEarly.P3Z95P8
import Discharge.CalEarly.P3Z95P9
import Discharge.CalEarly.P3Z95P10
import Discharge.CalEarly.P3Z95P11
import Discharge.CalEarly.P3Z95P12
import Discharge.CalEarly.P3Z95P13
import Discharge.CalEarly.P3Z95P14
import Discharge.CalEarly.P3Z95P15
import Discharge.CalEarly.P3Z95P16
import Discharge.CalEarly.P3Z95P17
import Discharge.CalEarly.P3Z95P18
import Discharge.CalEarly.P3Z95P19
import Discharge.CalEarly.P3Z95P20
import Discharge.CalEarly.P3Z95P21
import Discharge.CalEarly.P3Z95P22
import Discharge.CalEarly.P3Z95P23
import Discharge.CalEarly.P3Z95P24
import Discharge.CalEarly.P3Z95P25
import Discharge.CalEarly.P3Z95P26
import Discharge.CalEarly.P3Z95P27
import Discharge.CalEarly.P3Z95P28
import Discharge.CalEarly.P3Z95P29
import Discharge.CalEarly.P3Z95P30
import Discharge.CalEarly.P3Z95P31
import Discharge.CalEarly.P3Z95N0
import Discharge.CalEarly.P3Z95N1
import Discharge.CalEarly.P3Z95N2
import Discharge.CalEarly.P3Z95N3
import Discharge.CalEarly.P3Z95N4
import Discharge.CalEarly.P3Z95N5
import Discharge.CalEarly.P3Z95N6
import Discharge.CalEarly.P3Z95N7

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z95Ok

open CalLinksKernel P3Z95D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P3Z95P0.binP0, P3Z95P0.binP1, P3Z95P1.binP2, P3Z95P1.binP3, P3Z95P2.binP4,
    P3Z95P2.binP5, P3Z95P3.binP6, P3Z95P3.binP7, P3Z95P4.binP8, P3Z95P4.binP9,
    P3Z95P5.binP10, P3Z95P5.binP11, P3Z95P6.binP12, P3Z95P6.binP13, P3Z95P7.binP14,
    P3Z95P7.binP15, P3Z95P8.binP16, P3Z95P8.binP17, P3Z95P9.binP18, P3Z95P9.binP19,
    P3Z95P10.binP20, P3Z95P10.binP21, P3Z95P11.binP22, P3Z95P11.binP23, P3Z95P12.binP24,
    P3Z95P12.binP25, P3Z95P13.binP26, P3Z95P13.binP27, P3Z95P14.binP28, P3Z95P14.binP29,
    P3Z95P15.binP30, P3Z95P15.binP31, P3Z95P16.binP32, P3Z95P16.binP33, P3Z95P17.binP34,
    P3Z95P17.binP35, P3Z95P18.binP36, P3Z95P18.binP37, P3Z95P19.binP38, P3Z95P19.binP39,
    P3Z95P20.binP40, P3Z95P20.binP41, P3Z95P21.binP42, P3Z95P21.binP43, P3Z95P22.binP44,
    P3Z95P22.binP45, P3Z95P23.binP46, P3Z95P23.binP47, P3Z95P24.binP48, P3Z95P24.binP49,
    P3Z95P25.binP50, P3Z95P25.binP51, P3Z95P26.binP52, P3Z95P26.binP53, P3Z95P27.binP54,
    P3Z95P27.binP55, P3Z95P28.binP56, P3Z95P28.binP57, P3Z95P29.binP58, P3Z95P29.binP59,
    P3Z95P30.binP60, P3Z95P30.binP61, P3Z95P31.binP62, P3Z95P31.binP63]

private theorem posAligned : Aligned bands false 2147483648 0 pos :=
    ⟨P3Z95P0.holdsP0, rfl, rfl, P3Z95P0.holdsP1, rfl, rfl, P3Z95P1.holdsP2, rfl, rfl,
     P3Z95P1.holdsP3, rfl, rfl, P3Z95P2.holdsP4, rfl, rfl, P3Z95P2.holdsP5, rfl, rfl,
     P3Z95P3.holdsP6, rfl, rfl, P3Z95P3.holdsP7, rfl, rfl, P3Z95P4.holdsP8, rfl, rfl,
     P3Z95P4.holdsP9, rfl, rfl, P3Z95P5.holdsP10, rfl, rfl, P3Z95P5.holdsP11, rfl, rfl,
     P3Z95P6.holdsP12, rfl, rfl, P3Z95P6.holdsP13, rfl, rfl, P3Z95P7.holdsP14, rfl, rfl,
     P3Z95P7.holdsP15, rfl, rfl, P3Z95P8.holdsP16, rfl, rfl, P3Z95P8.holdsP17, rfl, rfl,
     P3Z95P9.holdsP18, rfl, rfl, P3Z95P9.holdsP19, rfl, rfl, P3Z95P10.holdsP20, rfl, rfl,
     P3Z95P10.holdsP21, rfl, rfl, P3Z95P11.holdsP22, rfl, rfl, P3Z95P11.holdsP23, rfl, rfl,
     P3Z95P12.holdsP24, rfl, rfl, P3Z95P12.holdsP25, rfl, rfl, P3Z95P13.holdsP26, rfl, rfl,
     P3Z95P13.holdsP27, rfl, rfl, P3Z95P14.holdsP28, rfl, rfl, P3Z95P14.holdsP29, rfl, rfl,
     P3Z95P15.holdsP30, rfl, rfl, P3Z95P15.holdsP31, rfl, rfl, P3Z95P16.holdsP32, rfl, rfl,
     P3Z95P16.holdsP33, rfl, rfl, P3Z95P17.holdsP34, rfl, rfl, P3Z95P17.holdsP35, rfl, rfl,
     P3Z95P18.holdsP36, rfl, rfl, P3Z95P18.holdsP37, rfl, rfl, P3Z95P19.holdsP38, rfl, rfl,
     P3Z95P19.holdsP39, rfl, rfl, P3Z95P20.holdsP40, rfl, rfl, P3Z95P20.holdsP41, rfl, rfl,
     P3Z95P21.holdsP42, rfl, rfl, P3Z95P21.holdsP43, rfl, rfl, P3Z95P22.holdsP44, rfl, rfl,
     P3Z95P22.holdsP45, rfl, rfl, P3Z95P23.holdsP46, rfl, rfl, P3Z95P23.holdsP47, rfl, rfl,
     P3Z95P24.holdsP48, rfl, rfl, P3Z95P24.holdsP49, rfl, rfl, P3Z95P25.holdsP50, rfl, rfl,
     P3Z95P25.holdsP51, rfl, rfl, P3Z95P26.holdsP52, rfl, rfl, P3Z95P26.holdsP53, rfl, rfl,
     P3Z95P27.holdsP54, rfl, rfl, P3Z95P27.holdsP55, rfl, rfl, P3Z95P28.holdsP56, rfl, rfl,
     P3Z95P28.holdsP57, rfl, rfl, P3Z95P29.holdsP58, rfl, rfl, P3Z95P29.holdsP59, rfl, rfl,
     P3Z95P30.holdsP60, rfl, rfl, P3Z95P30.holdsP61, rfl, rfl, P3Z95P31.holdsP62, rfl, rfl,
     P3Z95P31.holdsP63, rfl, rfl, trivial⟩

private theorem posOk : side 3 false 2147483648 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P3Z95N0.binN0, P3Z95N0.binN1, P3Z95N1.binN2, P3Z95N1.binN3, P3Z95N2.binN4,
    P3Z95N2.binN5, P3Z95N3.binN6, P3Z95N3.binN7, P3Z95N4.binN8, P3Z95N4.binN9,
    P3Z95N5.binN10, P3Z95N5.binN11, P3Z95N6.binN12, P3Z95N6.binN13, P3Z95N7.binN14,
    P3Z95N7.binN15]

private theorem negAligned : Aligned bands true 8589934592 0 neg :=
    ⟨P3Z95N0.holdsN0, rfl, rfl, P3Z95N0.holdsN1, rfl, rfl, P3Z95N1.holdsN2, rfl, rfl,
     P3Z95N1.holdsN3, rfl, rfl, P3Z95N2.holdsN4, rfl, rfl, P3Z95N2.holdsN5, rfl, rfl,
     P3Z95N3.holdsN6, rfl, rfl, P3Z95N3.holdsN7, rfl, rfl, P3Z95N4.holdsN8, rfl, rfl,
     P3Z95N4.holdsN9, rfl, rfl, P3Z95N5.holdsN10, rfl, rfl, P3Z95N5.holdsN11, rfl, rfl,
     P3Z95N6.holdsN12, rfl, rfl, P3Z95N6.holdsN13, rfl, rfl, P3Z95N7.holdsN14, rfl, rfl,
     P3Z95N7.holdsN15, rfl, rfl, trivial⟩

private theorem negOk : side 3 true 8589934592 neg = true := by
    decide +kernel

theorem block_ok : Block 3 ⟨false,765731312201⟩ ⟨false,785365448411⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,775548380306⟩)
        (pos := pos) (neg := neg)
        (rp := 2147483648) (rn := 8589934592)
        P3Z95B0.enclosed P3Z95B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z95Ok
