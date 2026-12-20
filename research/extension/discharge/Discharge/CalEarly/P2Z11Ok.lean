import Discharge.CalEarly.Block
import Discharge.CalEarly.P2Z11B0
import Discharge.CalEarly.P2Z11B1
import Discharge.CalEarly.P2Z11P0
import Discharge.CalEarly.P2Z11P1
import Discharge.CalEarly.P2Z11P2
import Discharge.CalEarly.P2Z11P3
import Discharge.CalEarly.P2Z11P4
import Discharge.CalEarly.P2Z11P5
import Discharge.CalEarly.P2Z11P6
import Discharge.CalEarly.P2Z11P7
import Discharge.CalEarly.P2Z11N0
import Discharge.CalEarly.P2Z11N1
import Discharge.CalEarly.P2Z11N2
import Discharge.CalEarly.P2Z11N3
import Discharge.CalEarly.P2Z11N4
import Discharge.CalEarly.P2Z11N5
import Discharge.CalEarly.P2Z11N6
import Discharge.CalEarly.P2Z11N7

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z11Ok

open CalLinksKernel P2Z11D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P2Z11P0.binP0, P2Z11P0.binP1, P2Z11P1.binP2, P2Z11P1.binP3, P2Z11P2.binP4,
    P2Z11P2.binP5, P2Z11P3.binP6, P2Z11P3.binP7, P2Z11P4.binP8, P2Z11P4.binP9,
    P2Z11P5.binP10, P2Z11P5.binP11, P2Z11P6.binP12, P2Z11P6.binP13, P2Z11P7.binP14,
    P2Z11P7.binP15]

private theorem posAligned : Aligned bands false 1207959552 0 pos :=
    ⟨P2Z11P0.holdsP0, rfl, rfl, P2Z11P0.holdsP1, rfl, rfl, P2Z11P1.holdsP2, rfl, rfl,
     P2Z11P1.holdsP3, rfl, rfl, P2Z11P2.holdsP4, rfl, rfl, P2Z11P2.holdsP5, rfl, rfl,
     P2Z11P3.holdsP6, rfl, rfl, P2Z11P3.holdsP7, rfl, rfl, P2Z11P4.holdsP8, rfl, rfl,
     P2Z11P4.holdsP9, rfl, rfl, P2Z11P5.holdsP10, rfl, rfl, P2Z11P5.holdsP11, rfl, rfl,
     P2Z11P6.holdsP12, rfl, rfl, P2Z11P6.holdsP13, rfl, rfl, P2Z11P7.holdsP14, rfl, rfl,
     P2Z11P7.holdsP15, rfl, rfl, trivial⟩

private theorem posOk : side 2 false 1207959552 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P2Z11N0.binN0, P2Z11N0.binN1, P2Z11N1.binN2, P2Z11N1.binN3, P2Z11N2.binN4,
    P2Z11N2.binN5, P2Z11N3.binN6, P2Z11N3.binN7, P2Z11N4.binN8, P2Z11N4.binN9,
    P2Z11N5.binN10, P2Z11N5.binN11, P2Z11N6.binN12, P2Z11N6.binN13, P2Z11N7.binN14,
    P2Z11N7.binN15]

private theorem negAligned : Aligned bands true 1207959552 0 neg :=
    ⟨P2Z11N0.holdsN0, rfl, rfl, P2Z11N0.holdsN1, rfl, rfl, P2Z11N1.holdsN2, rfl, rfl,
     P2Z11N1.holdsN3, rfl, rfl, P2Z11N2.holdsN4, rfl, rfl, P2Z11N2.holdsN5, rfl, rfl,
     P2Z11N3.holdsN6, rfl, rfl, P2Z11N3.holdsN7, rfl, rfl, P2Z11N4.holdsN8, rfl, rfl,
     P2Z11N4.holdsN9, rfl, rfl, P2Z11N5.holdsN10, rfl, rfl, P2Z11N5.holdsN11, rfl, rfl,
     P2Z11N6.holdsN12, rfl, rfl, P2Z11N6.holdsN13, rfl, rfl, P2Z11N7.holdsN14, rfl, rfl,
     P2Z11N7.holdsN15, rfl, rfl, trivial⟩

private theorem negOk : side 2 true 1207959552 neg = true := by
    decide +kernel

theorem block_ok : Block 2 ⟨true,866922629593⟩ ⟨true,845778175212⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,856350402402⟩)
        (pos := pos) (neg := neg)
        (rp := 1207959552) (rn := 1207959552)
        P2Z11B0.enclosed P2Z11B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z11Ok
