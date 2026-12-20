import Discharge.CalEarly.Block
import Discharge.CalEarly.P1Z26B0
import Discharge.CalEarly.P1Z26B1
import Discharge.CalEarly.P1Z26P0
import Discharge.CalEarly.P1Z26P1
import Discharge.CalEarly.P1Z26P2
import Discharge.CalEarly.P1Z26P3
import Discharge.CalEarly.P1Z26N0
import Discharge.CalEarly.P1Z26N1

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z26Ok

open CalLinksKernel P1Z26D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P1Z26P0.binP0, P1Z26P0.binP1, P1Z26P1.binP2, P1Z26P1.binP3, P1Z26P2.binP4,
    P1Z26P2.binP5, P1Z26P3.binP6, P1Z26P3.binP7]

private theorem posAligned : Aligned bands false 805306368 0 pos :=
    ⟨P1Z26P0.holdsP0, rfl, rfl, P1Z26P0.holdsP1, rfl, rfl, P1Z26P1.holdsP2, rfl, rfl,
     P1Z26P1.holdsP3, rfl, rfl, P1Z26P2.holdsP4, rfl, rfl, P1Z26P2.holdsP5, rfl, rfl,
     P1Z26P3.holdsP6, rfl, rfl, P1Z26P3.holdsP7, rfl, rfl, trivial⟩

private theorem posOk : side 1 false 805306368 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P1Z26N0.binN0, P1Z26N0.binN1, P1Z26N1.binN2, P1Z26N1.binN3]

private theorem negAligned : Aligned bands true 1610612736 0 neg :=
    ⟨P1Z26N0.holdsN0, rfl, rfl, P1Z26N0.holdsN1, rfl, rfl, P1Z26N1.holdsN2, rfl, rfl,
     P1Z26N1.holdsN3, rfl, rfl, trivial⟩

private theorem negOk : side 1 true 1610612736 neg = true := by
    decide +kernel

theorem block_ok : Block 1 ⟨true,412316860416⟩ ⟨true,377957122048⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,395136991232⟩)
        (pos := pos) (neg := neg)
        (rp := 805306368) (rn := 1610612736)
        P1Z26B0.enclosed P1Z26B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z26Ok
