import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 21 (ticks 4200..4399, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_21_0 : checkCellRangeFast gridList rowDnL rowUpL 4200 20 = true := by decide +kernel
private theorem cellChk_21_1 : checkCellRangeFast gridList rowDnL rowUpL 4220 20 = true := by decide +kernel
private theorem cellChk_21_2 : checkCellRangeFast gridList rowDnL rowUpL 4240 20 = true := by decide +kernel
private theorem cellChk_21_3 : checkCellRangeFast gridList rowDnL rowUpL 4260 20 = true := by decide +kernel
private theorem cellChk_21_4 : checkCellRangeFast gridList rowDnL rowUpL 4280 20 = true := by decide +kernel
private theorem cellChk_21_5 : checkCellRangeFast gridList rowDnL rowUpL 4300 20 = true := by decide +kernel
private theorem cellChk_21_6 : checkCellRangeFast gridList rowDnL rowUpL 4320 20 = true := by decide +kernel
private theorem cellChk_21_7 : checkCellRangeFast gridList rowDnL rowUpL 4340 20 = true := by decide +kernel
private theorem cellChk_21_8 : checkCellRangeFast gridList rowDnL rowUpL 4360 20 = true := by decide +kernel
private theorem cellChk_21_9 : checkCellRangeFast gridList rowDnL rowUpL 4380 20 = true := by decide +kernel

theorem cells_shard_21 : ∀ i : Fin 5569, 4200 ≤ i.val → i.val < 4400 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 4220
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 4240
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 4260
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 4280
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 4300
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 4320
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 4340
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 4360
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 4380
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_21_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
