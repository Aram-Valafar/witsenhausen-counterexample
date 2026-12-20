import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 3 (ticks 600..799, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_3_0 : checkCellRangeFast gridList rowDnL rowUpL 600 20 = true := by decide +kernel
private theorem cellChk_3_1 : checkCellRangeFast gridList rowDnL rowUpL 620 20 = true := by decide +kernel
private theorem cellChk_3_2 : checkCellRangeFast gridList rowDnL rowUpL 640 20 = true := by decide +kernel
private theorem cellChk_3_3 : checkCellRangeFast gridList rowDnL rowUpL 660 20 = true := by decide +kernel
private theorem cellChk_3_4 : checkCellRangeFast gridList rowDnL rowUpL 680 20 = true := by decide +kernel
private theorem cellChk_3_5 : checkCellRangeFast gridList rowDnL rowUpL 700 20 = true := by decide +kernel
private theorem cellChk_3_6 : checkCellRangeFast gridList rowDnL rowUpL 720 20 = true := by decide +kernel
private theorem cellChk_3_7 : checkCellRangeFast gridList rowDnL rowUpL 740 20 = true := by decide +kernel
private theorem cellChk_3_8 : checkCellRangeFast gridList rowDnL rowUpL 760 20 = true := by decide +kernel
private theorem cellChk_3_9 : checkCellRangeFast gridList rowDnL rowUpL 780 20 = true := by decide +kernel

theorem cells_shard_3 : ∀ i : Fin 5569, 600 ≤ i.val → i.val < 800 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 620
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 640
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 660
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 680
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 700
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 720
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 740
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 760
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 780
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_3_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
