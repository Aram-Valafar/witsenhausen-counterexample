import Discharge.CalEarly.Block
import Discharge.CalEarly.P2Z10B0
import Discharge.CalEarly.P2Z10B1
import Discharge.CalEarly.P2Z10P0
import Discharge.CalEarly.P2Z10P1
import Discharge.CalEarly.P2Z10P2
import Discharge.CalEarly.P2Z10P3
import Discharge.CalEarly.P2Z10P4
import Discharge.CalEarly.P2Z10P5
import Discharge.CalEarly.P2Z10P6
import Discharge.CalEarly.P2Z10P7
import Discharge.CalEarly.P2Z10N0
import Discharge.CalEarly.P2Z10N1
import Discharge.CalEarly.P2Z10N2
import Discharge.CalEarly.P2Z10N3
import Discharge.CalEarly.P2Z10N4
import Discharge.CalEarly.P2Z10N5
import Discharge.CalEarly.P2Z10N6
import Discharge.CalEarly.P2Z10N7

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z10Ok

open CalLinksKernel P2Z10D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P2Z10P0.binP0, P2Z10P0.binP1, P2Z10P1.binP2, P2Z10P1.binP3, P2Z10P2.binP4,
    P2Z10P2.binP5, P2Z10P3.binP6, P2Z10P3.binP7, P2Z10P4.binP8, P2Z10P4.binP9,
    P2Z10P5.binP10, P2Z10P5.binP11, P2Z10P6.binP12, P2Z10P6.binP13, P2Z10P7.binP14,
    P2Z10P7.binP15]

private theorem posAligned : Aligned bands false 1207959552 0 pos :=
    ⟨P2Z10P0.holdsP0, rfl, rfl, P2Z10P0.holdsP1, rfl, rfl, P2Z10P1.holdsP2, rfl, rfl,
     P2Z10P1.holdsP3, rfl, rfl, P2Z10P2.holdsP4, rfl, rfl, P2Z10P2.holdsP5, rfl, rfl,
     P2Z10P3.holdsP6, rfl, rfl, P2Z10P3.holdsP7, rfl, rfl, P2Z10P4.holdsP8, rfl, rfl,
     P2Z10P4.holdsP9, rfl, rfl, P2Z10P5.holdsP10, rfl, rfl, P2Z10P5.holdsP11, rfl, rfl,
     P2Z10P6.holdsP12, rfl, rfl, P2Z10P6.holdsP13, rfl, rfl, P2Z10P7.holdsP14, rfl, rfl,
     P2Z10P7.holdsP15, rfl, rfl, trivial⟩

private theorem posOk : side 2 false 1207959552 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P2Z10N0.binN0, P2Z10N0.binN1, P2Z10N1.binN2, P2Z10N1.binN3, P2Z10N2.binN4,
    P2Z10N2.binN5, P2Z10N3.binN6, P2Z10N3.binN7, P2Z10N4.binN8, P2Z10N4.binN9,
    P2Z10N5.binN10, P2Z10N5.binN11, P2Z10N6.binN12, P2Z10N6.binN13, P2Z10N7.binN14,
    P2Z10N7.binN15]

private theorem negAligned : Aligned bands true 1207959552 0 neg :=
    ⟨P2Z10N0.holdsN0, rfl, rfl, P2Z10N0.holdsN1, rfl, rfl, P2Z10N1.holdsN2, rfl, rfl,
     P2Z10N1.holdsN3, rfl, rfl, P2Z10N2.holdsN4, rfl, rfl, P2Z10N2.holdsN5, rfl, rfl,
     P2Z10N3.holdsN6, rfl, rfl, P2Z10N3.holdsN7, rfl, rfl, P2Z10N4.holdsN8, rfl, rfl,
     P2Z10N4.holdsN9, rfl, rfl, P2Z10N5.holdsN10, rfl, rfl, P2Z10N5.holdsN11, rfl, rfl,
     P2Z10N6.holdsN12, rfl, rfl, P2Z10N6.holdsN13, rfl, rfl, P2Z10N7.holdsN14, rfl, rfl,
     P2Z10N7.holdsN15, rfl, rfl, trivial⟩

private theorem negOk : side 2 true 1207959552 neg = true := by
    decide +kernel

theorem block_ok : Block 2 ⟨true,888067083973⟩ ⟨true,866922629593⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,877494856783⟩)
        (pos := pos) (neg := neg)
        (rp := 1207959552) (rn := 1207959552)
        P2Z10B0.enclosed P2Z10B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z10Ok
