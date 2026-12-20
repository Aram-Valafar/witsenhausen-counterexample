import Discharge.CalEarly.Block
import Discharge.CalEarly.P1Z86B0
import Discharge.CalEarly.P1Z86B1
import Discharge.CalEarly.P1Z86P0
import Discharge.CalEarly.P1Z86P1
import Discharge.CalEarly.P1Z86P2
import Discharge.CalEarly.P1Z86P3
import Discharge.CalEarly.P1Z86P4
import Discharge.CalEarly.P1Z86P5
import Discharge.CalEarly.P1Z86P6
import Discharge.CalEarly.P1Z86P7
import Discharge.CalEarly.P1Z86N0
import Discharge.CalEarly.P1Z86N1
import Discharge.CalEarly.P1Z86N2
import Discharge.CalEarly.P1Z86N3

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z86Ok

open CalLinksKernel P1Z86D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P1Z86P0.binP0, P1Z86P0.binP1, P1Z86P1.binP2, P1Z86P1.binP3, P1Z86P2.binP4,
    P1Z86P2.binP5, P1Z86P3.binP6, P1Z86P3.binP7, P1Z86P4.binP8, P1Z86P4.binP9,
    P1Z86P5.binP10, P1Z86P5.binP11, P1Z86P6.binP12, P1Z86P6.binP13, P1Z86P7.binP14,
    P1Z86P7.binP15]

private theorem posAligned : Aligned bands false 402653184 0 pos :=
    ⟨P1Z86P0.holdsP0, rfl, rfl, P1Z86P0.holdsP1, rfl, rfl, P1Z86P1.holdsP2, rfl, rfl,
     P1Z86P1.holdsP3, rfl, rfl, P1Z86P2.holdsP4, rfl, rfl, P1Z86P2.holdsP5, rfl, rfl,
     P1Z86P3.holdsP6, rfl, rfl, P1Z86P3.holdsP7, rfl, rfl, P1Z86P4.holdsP8, rfl, rfl,
     P1Z86P4.holdsP9, rfl, rfl, P1Z86P5.holdsP10, rfl, rfl, P1Z86P5.holdsP11, rfl, rfl,
     P1Z86P6.holdsP12, rfl, rfl, P1Z86P6.holdsP13, rfl, rfl, P1Z86P7.holdsP14, rfl, rfl,
     P1Z86P7.holdsP15, rfl, rfl, trivial⟩

private theorem posOk : side 1 false 402653184 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P1Z86N0.binN0, P1Z86N0.binN1, P1Z86N1.binN2, P1Z86N1.binN3, P1Z86N2.binN4,
    P1Z86N2.binN5, P1Z86N3.binN6, P1Z86N3.binN7]

private theorem negAligned : Aligned bands true 805306368 0 neg :=
    ⟨P1Z86N0.holdsN0, rfl, rfl, P1Z86N0.holdsN1, rfl, rfl, P1Z86N1.holdsN2, rfl, rfl,
     P1Z86N1.holdsN3, rfl, rfl, P1Z86N2.holdsN4, rfl, rfl, P1Z86N2.holdsN5, rfl, rfl,
     P1Z86N3.holdsN6, rfl, rfl, P1Z86N3.holdsN7, rfl, rfl, trivial⟩

private theorem negOk : side 1 true 805306368 neg = true := by
    decide +kernel

theorem block_ok : Block 1 ⟨false,987842478080⟩ ⟨false,996432412672⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,992137445376⟩)
        (pos := pos) (neg := neg)
        (rp := 402653184) (rn := 805306368)
        P1Z86B0.enclosed P1Z86B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z86Ok
