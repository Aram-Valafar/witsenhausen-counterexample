import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 13 (ticks 2600..2799, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_13_0 : checkCellRangeFast gridList rowDnL rowUpL 2600 20 = true := by decide +kernel
private theorem cellChk_13_1 : checkCellRangeFast gridList rowDnL rowUpL 2620 20 = true := by decide +kernel
private theorem cellChk_13_2 : checkCellRangeFast gridList rowDnL rowUpL 2640 20 = true := by decide +kernel
private theorem cellChk_13_3 : checkCellRangeFast gridList rowDnL rowUpL 2660 20 = true := by decide +kernel
private theorem cellChk_13_4 : checkCellRangeFast gridList rowDnL rowUpL 2680 20 = true := by decide +kernel
private theorem cellChk_13_5 : checkCellRangeFast gridList rowDnL rowUpL 2700 20 = true := by decide +kernel
private theorem cellChk_13_6 : checkCellRangeFast gridList rowDnL rowUpL 2720 20 = true := by decide +kernel
private theorem cellChk_13_7 : checkCellRangeFast gridList rowDnL rowUpL 2740 20 = true := by decide +kernel
private theorem cellChk_13_8 : checkCellRangeFast gridList rowDnL rowUpL 2760 20 = true := by decide +kernel
private theorem cellChk_13_9 : checkCellRangeFast gridList rowDnL rowUpL 2780 20 = true := by decide +kernel

theorem cells_shard_13 : ∀ i : Fin 5569, 2600 ≤ i.val → i.val < 2800 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 2620
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 2640
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 2660
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 2680
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 2700
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 2720
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 2740
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 2760
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 2780
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_13_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
