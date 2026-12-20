import Discharge.CalEarly.Block
import Discharge.CalEarly.P2Z71B0
import Discharge.CalEarly.P2Z71B1
import Discharge.CalEarly.P2Z71P0
import Discharge.CalEarly.P2Z71P1
import Discharge.CalEarly.P2Z71P2
import Discharge.CalEarly.P2Z71P3
import Discharge.CalEarly.P2Z71P4
import Discharge.CalEarly.P2Z71P5
import Discharge.CalEarly.P2Z71P6
import Discharge.CalEarly.P2Z71P7
import Discharge.CalEarly.P2Z71N0
import Discharge.CalEarly.P2Z71N1
import Discharge.CalEarly.P2Z71N2
import Discharge.CalEarly.P2Z71N3

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z71Ok

open CalLinksKernel P2Z71D

set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

private def pos : List Bin := [
    P2Z71P0.binP0, P2Z71P0.binP1, P2Z71P1.binP2, P2Z71P1.binP3, P2Z71P2.binP4,
    P2Z71P2.binP5, P2Z71P3.binP6, P2Z71P3.binP7, P2Z71P4.binP8, P2Z71P4.binP9,
    P2Z71P5.binP10, P2Z71P5.binP11, P2Z71P6.binP12, P2Z71P6.binP13, P2Z71P7.binP14,
    P2Z71P7.binP15]

private theorem posAligned : Aligned bands false 1207959552 0 pos :=
    ⟨P2Z71P0.holdsP0, rfl, rfl, P2Z71P0.holdsP1, rfl, rfl, P2Z71P1.holdsP2, rfl, rfl,
     P2Z71P1.holdsP3, rfl, rfl, P2Z71P2.holdsP4, rfl, rfl, P2Z71P2.holdsP5, rfl, rfl,
     P2Z71P3.holdsP6, rfl, rfl, P2Z71P3.holdsP7, rfl, rfl, P2Z71P4.holdsP8, rfl, rfl,
     P2Z71P4.holdsP9, rfl, rfl, P2Z71P5.holdsP10, rfl, rfl, P2Z71P5.holdsP11, rfl, rfl,
     P2Z71P6.holdsP12, rfl, rfl, P2Z71P6.holdsP13, rfl, rfl, P2Z71P7.holdsP14, rfl, rfl,
     P2Z71P7.holdsP15, rfl, rfl, trivial⟩

private theorem posOk : side 2 false 1207959552 pos = true := by
    decide +kernel

private def neg : List Bin := [
    P2Z71N0.binN0, P2Z71N0.binN1, P2Z71N1.binN2, P2Z71N1.binN3, P2Z71N2.binN4,
    P2Z71N2.binN5, P2Z71N3.binN6, P2Z71N3.binN7]

private theorem negAligned : Aligned bands true 2415919104 0 neg :=
    ⟨P2Z71N0.holdsN0, rfl, rfl, P2Z71N0.holdsN1, rfl, rfl, P2Z71N1.holdsN2, rfl, rfl,
     P2Z71N1.holdsN3, rfl, rfl, P2Z71N2.holdsN4, rfl, rfl, P2Z71N2.holdsN5, rfl, rfl,
     P2Z71N3.holdsN6, rfl, rfl, P2Z71N3.holdsN7, rfl, rfl, trivial⟩

private theorem negOk : side 2 true 2415919104 neg = true := by
    decide +kernel

theorem block_ok : Block 2 ⟨false,401744633226⟩ ⟨false,422889087606⟩ :=
    block (d := bands) (d0 := d0) (d1 := d1) (mid := ⟨false,412316860416⟩)
        (pos := pos) (neg := neg)
        (rp := 1207959552) (rn := 2415919104)
        P2Z71B0.enclosed P2Z71B1.enclosed posAligned negAligned
        (by decide +kernel) (by decide +kernel) posOk negOk

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z71Ok
