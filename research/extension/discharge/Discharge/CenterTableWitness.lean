import Discharge.CenterTable.Mesh
import Discharge.CenterTable.Rows
import Discharge.CenterTable.Binary
import Discharge.CenterTable.StartEnd
import Discharge.CenterTable.Pairs

/-! Barrel module importing all 32 verified `CenterCells.table` leaves (`mesh`, `rows`,
`cover`, `binary`, `start`, `finish`, `endL`, `endR`, `pair`) under concrete witness
`CenterTable.D : CGrid.Table`. Only `stepL` and `stepR` remain. -/

namespace Witsenhausen.Anchor.Discharge.CenterTableWitness

noncomputable abbrev D := CenterTable.D

end Witsenhausen.Anchor.Discharge.CenterTableWitness
