import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 12 (ticks 2400..2599, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_12_0 : checkCellRangeFast gridList rowDnL rowUpL 2400 20 = true := by decide +kernel
private theorem cellChk_12_1 : checkCellRangeFast gridList rowDnL rowUpL 2420 20 = true := by decide +kernel
private theorem cellChk_12_2 : checkCellRangeFast gridList rowDnL rowUpL 2440 20 = true := by decide +kernel
private theorem cellChk_12_3 : checkCellRangeFast gridList rowDnL rowUpL 2460 20 = true := by decide +kernel
private theorem cellChk_12_4 : checkCellRangeFast gridList rowDnL rowUpL 2480 20 = true := by decide +kernel
private theorem cellChk_12_5 : checkCellRangeFast gridList rowDnL rowUpL 2500 20 = true := by decide +kernel
private theorem cellChk_12_6 : checkCellRangeFast gridList rowDnL rowUpL 2520 20 = true := by decide +kernel
private theorem cellChk_12_7 : checkCellRangeFast gridList rowDnL rowUpL 2540 20 = true := by decide +kernel
private theorem cellChk_12_8 : checkCellRangeFast gridList rowDnL rowUpL 2560 20 = true := by decide +kernel
private theorem cellChk_12_9 : checkCellRangeFast gridList rowDnL rowUpL 2580 20 = true := by decide +kernel

theorem cells_shard_12 : ∀ i : Fin 5569, 2400 ≤ i.val → i.val < 2600 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 2420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 2440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 2460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 2480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 2500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 2520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 2540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 2560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 2580
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_12_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
