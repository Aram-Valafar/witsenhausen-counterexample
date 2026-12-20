import Discharge.CalEarly.Block
import Discharge.CalEarly.P1Z32B0
import Discharge.CalEarly.P1Z32B1
import Discharge.CalEarly.P1Z32P0
import Discharge.CalEarly.P1Z32P1
import Discharge.CalEarly.P1Z32P2
import Discharge.CalEarly.P1Z32P3
import Discharge.CalEarly.P1Z32N0
import Discharge.CalEarly.P1Z32N1

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z32Ok

open CalLinksKernel P1Z32D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P1Z32P0.binP0, P1Z32P0.binP1, P1Z32P1.binP2, P1Z32P1.binP3, P1Z32P2.binP4,
    P1Z32P2.binP5, P1Z32P3.binP6, P1Z32P3.binP7]

private theorem posAligned : Aligned bands false 805306368 0 pos :=
    ⟨P1Z32P0.holdsP0, rfl, rfl, P1Z32P0.holdsP1, rfl, rfl, P1Z32P1.holdsP2, rfl, rfl,
     P1Z32P1.holdsP3, rfl, rfl, P1Z32P2.holdsP4, rfl, rfl, P1Z32P2.holdsP5, rfl, rfl,
     P1Z32P3.holdsP6, rfl, rfl, P1Z32P3.holdsP7, rfl, rfl, trivial⟩

private theorem posOk : side 1 false 805306368 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P1Z32N0.binN0, P1Z32N0.binN1, P1Z32N1.binN2, P1Z32N1.binN3]

private theorem negAligned : Aligned bands true 1610612736 0 neg :=
    ⟨P1Z32N0.holdsN0, rfl, rfl, P1Z32N0.holdsN1, rfl, rfl, P1Z32N1.holdsN2, rfl, rfl,
     P1Z32N1.holdsN3, rfl, rfl, trivial⟩

private theorem negOk : side 1 true 1610612736 neg = true := by
    decide +kernel

theorem block_ok : Block 1 ⟨true,206158430208⟩ ⟨true,171798691840⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,188978561024⟩)
        (pos := pos) (neg := neg)
        (rp := 805306368) (rn := 1610612736)
        P1Z32B0.enclosed P1Z32B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z32Ok
