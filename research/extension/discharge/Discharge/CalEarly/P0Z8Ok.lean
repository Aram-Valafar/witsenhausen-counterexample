import Discharge.CalEarly.Block
import Discharge.CalEarly.P0Z8B0
import Discharge.CalEarly.P0Z8B1
import Discharge.CalEarly.P0Z8P0
import Discharge.CalEarly.P0Z8N0

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z8Ok

open CalLinksKernel P0Z8D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P0Z8P0.binP0, P0Z8P0.binP1]

private theorem posAligned : Aligned bands false 1073741824 0 pos :=
    ⟨P0Z8P0.holdsP0, rfl, rfl, P0Z8P0.holdsP1, rfl, rfl, trivial⟩

private theorem posOk : side 0 false 1073741824 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P0Z8N0.binN0, P0Z8N0.binN1]

private theorem negAligned : Aligned bands true 1073741824 0 neg :=
    ⟨P0Z8N0.holdsN0, rfl, rfl, P0Z8N0.holdsN1, rfl, rfl, trivial⟩

private theorem negOk : side 0 true 1073741824 neg = true := by
    decide +kernel

theorem block_ok : Block 0 ⟨true,687194767360⟩ ⟨true,549755813888⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨true,618475290624⟩)
        (pos := pos) (neg := neg)
        (rp := 1073741824) (rn := 1073741824)
        P0Z8B0.enclosed P0Z8B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z8Ok
