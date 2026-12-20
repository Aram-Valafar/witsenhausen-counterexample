import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 27 (ticks 5400..5568, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_27_0 : checkCellRangeFast gridList rowDnL rowUpL 5400 20 = true := by decide +kernel
private theorem cellChk_27_1 : checkCellRangeFast gridList rowDnL rowUpL 5420 20 = true := by decide +kernel
private theorem cellChk_27_2 : checkCellRangeFast gridList rowDnL rowUpL 5440 20 = true := by decide +kernel
private theorem cellChk_27_3 : checkCellRangeFast gridList rowDnL rowUpL 5460 20 = true := by decide +kernel
private theorem cellChk_27_4 : checkCellRangeFast gridList rowDnL rowUpL 5480 20 = true := by decide +kernel
private theorem cellChk_27_5 : checkCellRangeFast gridList rowDnL rowUpL 5500 20 = true := by decide +kernel
private theorem cellChk_27_6 : checkCellRangeFast gridList rowDnL rowUpL 5520 20 = true := by decide +kernel
private theorem cellChk_27_7 : checkCellRangeFast gridList rowDnL rowUpL 5540 20 = true := by decide +kernel
private theorem cellChk_27_8 : checkCellRangeFast gridList rowDnL rowUpL 5560 9 = true := by decide +kernel

theorem cells_shard_27 : ∀ i : Fin 5569, 5400 ≤ i.val → i.val < 5569 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 5420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 5440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 5460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 5480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 5500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 5520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 5540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 5560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_7 i (by omega) h7
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_27_8 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
