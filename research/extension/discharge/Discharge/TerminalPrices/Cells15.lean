import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 15 (ticks 3000..3199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_15_0 : checkCellRangeFast gridList rowDnL rowUpL 3000 20 = true := by decide +kernel
private theorem cellChk_15_1 : checkCellRangeFast gridList rowDnL rowUpL 3020 20 = true := by decide +kernel
private theorem cellChk_15_2 : checkCellRangeFast gridList rowDnL rowUpL 3040 20 = true := by decide +kernel
private theorem cellChk_15_3 : checkCellRangeFast gridList rowDnL rowUpL 3060 20 = true := by decide +kernel
private theorem cellChk_15_4 : checkCellRangeFast gridList rowDnL rowUpL 3080 20 = true := by decide +kernel
private theorem cellChk_15_5 : checkCellRangeFast gridList rowDnL rowUpL 3100 20 = true := by decide +kernel
private theorem cellChk_15_6 : checkCellRangeFast gridList rowDnL rowUpL 3120 20 = true := by decide +kernel
private theorem cellChk_15_7 : checkCellRangeFast gridList rowDnL rowUpL 3140 20 = true := by decide +kernel
private theorem cellChk_15_8 : checkCellRangeFast gridList rowDnL rowUpL 3160 20 = true := by decide +kernel
private theorem cellChk_15_9 : checkCellRangeFast gridList rowDnL rowUpL 3180 20 = true := by decide +kernel

theorem cells_shard_15 : ∀ i : Fin 5569, 3000 ≤ i.val → i.val < 3200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 3020
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 3040
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 3060
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 3080
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 3100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 3120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 3140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 3160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 3180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_15_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
