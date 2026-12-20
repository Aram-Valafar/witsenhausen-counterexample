import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 16 (ticks 3200..3399, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_16_0 : checkCellRangeFast gridList rowDnL rowUpL 3200 20 = true := by decide +kernel
private theorem cellChk_16_1 : checkCellRangeFast gridList rowDnL rowUpL 3220 20 = true := by decide +kernel
private theorem cellChk_16_2 : checkCellRangeFast gridList rowDnL rowUpL 3240 20 = true := by decide +kernel
private theorem cellChk_16_3 : checkCellRangeFast gridList rowDnL rowUpL 3260 20 = true := by decide +kernel
private theorem cellChk_16_4 : checkCellRangeFast gridList rowDnL rowUpL 3280 20 = true := by decide +kernel
private theorem cellChk_16_5 : checkCellRangeFast gridList rowDnL rowUpL 3300 20 = true := by decide +kernel
private theorem cellChk_16_6 : checkCellRangeFast gridList rowDnL rowUpL 3320 20 = true := by decide +kernel
private theorem cellChk_16_7 : checkCellRangeFast gridList rowDnL rowUpL 3340 20 = true := by decide +kernel
private theorem cellChk_16_8 : checkCellRangeFast gridList rowDnL rowUpL 3360 20 = true := by decide +kernel
private theorem cellChk_16_9 : checkCellRangeFast gridList rowDnL rowUpL 3380 20 = true := by decide +kernel

theorem cells_shard_16 : ∀ i : Fin 5569, 3200 ≤ i.val → i.val < 3400 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 3220
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 3240
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 3260
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 3280
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 3300
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 3320
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 3340
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 3360
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 3380
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_16_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
