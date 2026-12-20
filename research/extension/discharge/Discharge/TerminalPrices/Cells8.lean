import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 8 (ticks 1600..1799, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_8_0 : checkCellRangeFast gridList rowDnL rowUpL 1600 20 = true := by decide +kernel
private theorem cellChk_8_1 : checkCellRangeFast gridList rowDnL rowUpL 1620 20 = true := by decide +kernel
private theorem cellChk_8_2 : checkCellRangeFast gridList rowDnL rowUpL 1640 20 = true := by decide +kernel
private theorem cellChk_8_3 : checkCellRangeFast gridList rowDnL rowUpL 1660 20 = true := by decide +kernel
private theorem cellChk_8_4 : checkCellRangeFast gridList rowDnL rowUpL 1680 20 = true := by decide +kernel
private theorem cellChk_8_5 : checkCellRangeFast gridList rowDnL rowUpL 1700 20 = true := by decide +kernel
private theorem cellChk_8_6 : checkCellRangeFast gridList rowDnL rowUpL 1720 20 = true := by decide +kernel
private theorem cellChk_8_7 : checkCellRangeFast gridList rowDnL rowUpL 1740 20 = true := by decide +kernel
private theorem cellChk_8_8 : checkCellRangeFast gridList rowDnL rowUpL 1760 20 = true := by decide +kernel
private theorem cellChk_8_9 : checkCellRangeFast gridList rowDnL rowUpL 1780 20 = true := by decide +kernel

theorem cells_shard_8 : ∀ i : Fin 5569, 1600 ≤ i.val → i.val < 1800 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 1620
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 1640
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 1660
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 1680
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1700
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1720
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1740
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1760
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1780
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_8_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
