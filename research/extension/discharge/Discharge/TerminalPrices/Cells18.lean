import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 18 (ticks 3600..3799, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_18_0 : checkCellRangeFast gridList rowDnL rowUpL 3600 20 = true := by decide +kernel
private theorem cellChk_18_1 : checkCellRangeFast gridList rowDnL rowUpL 3620 20 = true := by decide +kernel
private theorem cellChk_18_2 : checkCellRangeFast gridList rowDnL rowUpL 3640 20 = true := by decide +kernel
private theorem cellChk_18_3 : checkCellRangeFast gridList rowDnL rowUpL 3660 20 = true := by decide +kernel
private theorem cellChk_18_4 : checkCellRangeFast gridList rowDnL rowUpL 3680 20 = true := by decide +kernel
private theorem cellChk_18_5 : checkCellRangeFast gridList rowDnL rowUpL 3700 20 = true := by decide +kernel
private theorem cellChk_18_6 : checkCellRangeFast gridList rowDnL rowUpL 3720 20 = true := by decide +kernel
private theorem cellChk_18_7 : checkCellRangeFast gridList rowDnL rowUpL 3740 20 = true := by decide +kernel
private theorem cellChk_18_8 : checkCellRangeFast gridList rowDnL rowUpL 3760 20 = true := by decide +kernel
private theorem cellChk_18_9 : checkCellRangeFast gridList rowDnL rowUpL 3780 20 = true := by decide +kernel

theorem cells_shard_18 : ∀ i : Fin 5569, 3600 ≤ i.val → i.val < 3800 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 3620
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 3640
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 3660
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 3680
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 3700
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 3720
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 3740
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 3760
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 3780
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_18_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
