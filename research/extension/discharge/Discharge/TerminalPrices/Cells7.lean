import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 7 (ticks 1400..1599, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_7_0 : checkCellRangeFast gridList rowDnL rowUpL 1400 20 = true := by decide +kernel
private theorem cellChk_7_1 : checkCellRangeFast gridList rowDnL rowUpL 1420 20 = true := by decide +kernel
private theorem cellChk_7_2 : checkCellRangeFast gridList rowDnL rowUpL 1440 20 = true := by decide +kernel
private theorem cellChk_7_3 : checkCellRangeFast gridList rowDnL rowUpL 1460 20 = true := by decide +kernel
private theorem cellChk_7_4 : checkCellRangeFast gridList rowDnL rowUpL 1480 20 = true := by decide +kernel
private theorem cellChk_7_5 : checkCellRangeFast gridList rowDnL rowUpL 1500 20 = true := by decide +kernel
private theorem cellChk_7_6 : checkCellRangeFast gridList rowDnL rowUpL 1520 20 = true := by decide +kernel
private theorem cellChk_7_7 : checkCellRangeFast gridList rowDnL rowUpL 1540 20 = true := by decide +kernel
private theorem cellChk_7_8 : checkCellRangeFast gridList rowDnL rowUpL 1560 20 = true := by decide +kernel
private theorem cellChk_7_9 : checkCellRangeFast gridList rowDnL rowUpL 1580 20 = true := by decide +kernel

theorem cells_shard_7 : ∀ i : Fin 5569, 1400 ≤ i.val → i.val < 1600 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 1420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 1440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 1460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 1480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1580
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_7_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
