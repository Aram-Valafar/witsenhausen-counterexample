import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 2 (ticks 400..599, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_2_0 : checkCellRangeFast gridList rowDnL rowUpL 400 20 = true := by decide +kernel
private theorem cellChk_2_1 : checkCellRangeFast gridList rowDnL rowUpL 420 20 = true := by decide +kernel
private theorem cellChk_2_2 : checkCellRangeFast gridList rowDnL rowUpL 440 20 = true := by decide +kernel
private theorem cellChk_2_3 : checkCellRangeFast gridList rowDnL rowUpL 460 20 = true := by decide +kernel
private theorem cellChk_2_4 : checkCellRangeFast gridList rowDnL rowUpL 480 20 = true := by decide +kernel
private theorem cellChk_2_5 : checkCellRangeFast gridList rowDnL rowUpL 500 20 = true := by decide +kernel
private theorem cellChk_2_6 : checkCellRangeFast gridList rowDnL rowUpL 520 20 = true := by decide +kernel
private theorem cellChk_2_7 : checkCellRangeFast gridList rowDnL rowUpL 540 20 = true := by decide +kernel
private theorem cellChk_2_8 : checkCellRangeFast gridList rowDnL rowUpL 560 20 = true := by decide +kernel
private theorem cellChk_2_9 : checkCellRangeFast gridList rowDnL rowUpL 580 20 = true := by decide +kernel

theorem cells_shard_2 : ∀ i : Fin 5569, 400 ≤ i.val → i.val < 600 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 580
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_2_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
