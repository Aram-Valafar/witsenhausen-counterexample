import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 17 (ticks 3400..3599, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_17_0 : checkCellRangeFast gridList rowDnL rowUpL 3400 20 = true := by decide +kernel
private theorem cellChk_17_1 : checkCellRangeFast gridList rowDnL rowUpL 3420 20 = true := by decide +kernel
private theorem cellChk_17_2 : checkCellRangeFast gridList rowDnL rowUpL 3440 20 = true := by decide +kernel
private theorem cellChk_17_3 : checkCellRangeFast gridList rowDnL rowUpL 3460 20 = true := by decide +kernel
private theorem cellChk_17_4 : checkCellRangeFast gridList rowDnL rowUpL 3480 20 = true := by decide +kernel
private theorem cellChk_17_5 : checkCellRangeFast gridList rowDnL rowUpL 3500 20 = true := by decide +kernel
private theorem cellChk_17_6 : checkCellRangeFast gridList rowDnL rowUpL 3520 20 = true := by decide +kernel
private theorem cellChk_17_7 : checkCellRangeFast gridList rowDnL rowUpL 3540 20 = true := by decide +kernel
private theorem cellChk_17_8 : checkCellRangeFast gridList rowDnL rowUpL 3560 20 = true := by decide +kernel
private theorem cellChk_17_9 : checkCellRangeFast gridList rowDnL rowUpL 3580 20 = true := by decide +kernel

theorem cells_shard_17 : ∀ i : Fin 5569, 3400 ≤ i.val → i.val < 3600 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 3420
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 3440
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 3460
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 3480
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 3500
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 3520
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 3540
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 3560
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 3580
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_17_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
