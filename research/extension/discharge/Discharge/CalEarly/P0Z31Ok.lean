import Discharge.CalEarly.Block
import Discharge.CalEarly.P0Z31B0
import Discharge.CalEarly.P0Z31B1
import Discharge.CalEarly.P0Z31P0
import Discharge.CalEarly.P0Z31N0

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z31Ok

open CalLinksKernel P0Z31D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P0Z31P0.binP0, P0Z31P0.binP1]

private theorem posAligned : Aligned bands false 1073741824 0 pos :=
    ⟨P0Z31P0.holdsP0, rfl, rfl, P0Z31P0.holdsP1, rfl, rfl, trivial⟩

private theorem posOk : side 0 false 1073741824 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P0Z31N0.binN0, P0Z31N0.binN1]

private theorem negAligned : Aligned bands true 1073741824 0 neg :=
    ⟨P0Z31N0.holdsN0, rfl, rfl, P0Z31N0.holdsN1, rfl, rfl, trivial⟩

private theorem negOk : side 0 true 1073741824 neg = true := by
    decide +kernel

theorem block_ok : Block 0 ⟨false,1030792151040⟩ ⟨false,1047972020224⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,1039382085632⟩)
        (pos := pos) (neg := neg)
        (rp := 1073741824) (rn := 1073741824)
        P0Z31B0.enclosed P0Z31B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z31Ok
