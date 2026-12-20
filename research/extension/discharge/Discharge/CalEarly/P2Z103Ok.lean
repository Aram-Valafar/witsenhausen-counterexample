import Discharge.CalEarly.Block
import Discharge.CalEarly.P2Z103B0
import Discharge.CalEarly.P2Z103B1
import Discharge.CalEarly.P2Z103P0
import Discharge.CalEarly.P2Z103P1
import Discharge.CalEarly.P2Z103P2
import Discharge.CalEarly.P2Z103P3
import Discharge.CalEarly.P2Z103P4
import Discharge.CalEarly.P2Z103P5
import Discharge.CalEarly.P2Z103P6
import Discharge.CalEarly.P2Z103P7
import Discharge.CalEarly.P2Z103N0
import Discharge.CalEarly.P2Z103N1
import Discharge.CalEarly.P2Z103N2
import Discharge.CalEarly.P2Z103N3

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z103Ok

open CalLinksKernel P2Z103D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P2Z103P0.binP0, P2Z103P0.binP1, P2Z103P1.binP2, P2Z103P1.binP3, P2Z103P2.binP4,
    P2Z103P2.binP5, P2Z103P3.binP6, P2Z103P3.binP7, P2Z103P4.binP8, P2Z103P4.binP9,
    P2Z103P5.binP10, P2Z103P5.binP11, P2Z103P6.binP12, P2Z103P6.binP13, P2Z103P7.binP14,
    P2Z103P7.binP15]

private theorem posAligned : Aligned bands false 1207959552 0 pos :=
    ⟨P2Z103P0.holdsP0, rfl, rfl, P2Z103P0.holdsP1, rfl, rfl, P2Z103P1.holdsP2, rfl, rfl,
     P2Z103P1.holdsP3, rfl, rfl, P2Z103P2.holdsP4, rfl, rfl, P2Z103P2.holdsP5, rfl, rfl,
     P2Z103P3.holdsP6, rfl, rfl, P2Z103P3.holdsP7, rfl, rfl, P2Z103P4.holdsP8, rfl, rfl,
     P2Z103P4.holdsP9, rfl, rfl, P2Z103P5.holdsP10, rfl, rfl, P2Z103P5.holdsP11, rfl, rfl,
     P2Z103P6.holdsP12, rfl, rfl, P2Z103P6.holdsP13, rfl, rfl, P2Z103P7.holdsP14, rfl, rfl,
     P2Z103P7.holdsP15, rfl, rfl, trivial⟩

private theorem posOk : side 2 false 1207959552 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P2Z103N0.binN0, P2Z103N0.binN1, P2Z103N1.binN2, P2Z103N1.binN3, P2Z103N2.binN4,
    P2Z103N2.binN5, P2Z103N3.binN6, P2Z103N3.binN7]

private theorem negAligned : Aligned bands true 2415919104 0 neg :=
    ⟨P2Z103N0.holdsN0, rfl, rfl, P2Z103N0.holdsN1, rfl, rfl, P2Z103N1.holdsN2, rfl, rfl,
     P2Z103N1.holdsN3, rfl, rfl, P2Z103N2.holdsN4, rfl, rfl, P2Z103N2.holdsN5, rfl, rfl,
     P2Z103N3.holdsN6, rfl, rfl, P2Z103N3.holdsN7, rfl, rfl, trivial⟩

private theorem negOk : side 2 true 2415919104 neg = true := by
    decide +kernel

theorem block_ok : Block 2 ⟨false,1078367173396⟩ ⟨false,1099511627776⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,1088939400586⟩)
        (pos := pos) (neg := neg)
        (rp := 1207959552) (rn := 2415919104)
        P2Z103B0.enclosed P2Z103B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z103Ok
