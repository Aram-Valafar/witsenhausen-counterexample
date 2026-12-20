import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 26 (ticks 5200..5399, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_26_0 : checkCellRangeFast gridList rowDnL rowUpL 5200 20 = true := by decide +kernel
private theorem cellChk_26_1 : checkCellRangeFast gridList rowDnL rowUpL 5220 20 = true := by decide +kernel
private theorem cellChk_26_2 : checkCellRangeFast gridList rowDnL rowUpL 5240 20 = true := by decide +kernel
private theorem cellChk_26_3 : checkCellRangeFast gridList rowDnL rowUpL 5260 20 = true := by decide +kernel
private theorem cellChk_26_4 : checkCellRangeFast gridList rowDnL rowUpL 5280 20 = true := by decide +kernel
private theorem cellChk_26_5 : checkCellRangeFast gridList rowDnL rowUpL 5300 20 = true := by decide +kernel
private theorem cellChk_26_6 : checkCellRangeFast gridList rowDnL rowUpL 5320 20 = true := by decide +kernel
private theorem cellChk_26_7 : checkCellRangeFast gridList rowDnL rowUpL 5340 20 = true := by decide +kernel
private theorem cellChk_26_8 : checkCellRangeFast gridList rowDnL rowUpL 5360 20 = true := by decide +kernel
private theorem cellChk_26_9 : checkCellRangeFast gridList rowDnL rowUpL 5380 20 = true := by decide +kernel

theorem cells_shard_26 : ∀ i : Fin 5569, 5200 ≤ i.val → i.val < 5400 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 5220
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 5240
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 5260
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 5280
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 5300
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 5320
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 5340
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 5360
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 5380
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_26_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
