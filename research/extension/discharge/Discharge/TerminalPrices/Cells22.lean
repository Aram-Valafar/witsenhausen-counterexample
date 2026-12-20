import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 22 (ticks 4400..4599, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_22_0 : checkCellRangeFast gridList rowDnL rowUpL 4400 20 = true := by decide +kernel
private theorem cellChk_22_1 : checkCellRangeFast gridList rowDnL rowUpL 4420 20 = true := by decide +kernel
private theorem cellChk_22_2 : checkCellRangeFast gridList rowDnL rowUpL 4440 20 = true := by decide +kernel
private theorem cellChk_22_3 : checkCellRangeFast gridList rowDnL rowUpL 4460 20 = true := by decide +kernel
private theorem cellChk_22_4 : checkCellRangeFast gridList rowDnL rowUpL 4480 20 = true := by decide +kernel
private theorem cellChk_22_5 : checkCellRangeFast gridList rowDnL rowUpL 4500 20 = true := by decide +kernel
private theorem cellChk_22_6 : checkCellRangeFast gridList rowDnL rowUpL 4520 20 = true := by decide +kernel
private theorem cellChk_22_7 : checkCellRangeFast gridList rowDnL rowUpL 4540 20 = true := by decide +kernel
private theorem cellChk_22_8 : checkCellRangeFast gridList rowDnL rowUpL 4560 20 = true := by decide +kernel
private theorem cellChk_22_9 : checkCellRangeFast gridList rowDnL rowUpL 4580 20 = true := by decide +kernel

theorem cells_shard_22 : ∀ i : Fin 5569, 4400 ≤ i.val → i.val < 4600 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 4420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 4440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 4460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 4480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 4500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 4520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 4540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 4560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 4580
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_22_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
