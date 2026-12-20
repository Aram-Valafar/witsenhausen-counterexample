import Discharge.CalEarly.Block
import Discharge.CalEarly.P0Z24B0
import Discharge.CalEarly.P0Z24B1
import Discharge.CalEarly.P0Z24P0
import Discharge.CalEarly.P0Z24N0

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z24Ok

open CalLinksKernel P0Z24D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P0Z24P0.binP0, P0Z24P0.binP1]

private theorem posAligned : Aligned bands false 1073741824 0 pos :=
    ⟨P0Z24P0.holdsP0, rfl, rfl, P0Z24P0.holdsP1, rfl, rfl, trivial⟩

private theorem posOk : side 0 false 1073741824 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P0Z24N0.binN0, P0Z24N0.binN1]

private theorem negAligned : Aligned bands true 1073741824 0 neg :=
    ⟨P0Z24N0.holdsN0, rfl, rfl, P0Z24N0.holdsN1, rfl, rfl, trivial⟩

private theorem negOk : side 0 true 1073741824 neg = true := by
    decide +kernel

theorem block_ok : Block 0 ⟨false,824633720832⟩ ⟨false,858993459200⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,841813590016⟩)
        (pos := pos) (neg := neg)
        (rp := 1073741824) (rn := 1073741824)
        P0Z24B0.enclosed P0Z24B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z24Ok
