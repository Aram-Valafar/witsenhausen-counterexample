import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 25 (ticks 5000..5199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_25_0 : checkCellRangeFast gridList rowDnL rowUpL 5000 20 = true := by decide +kernel
private theorem cellChk_25_1 : checkCellRangeFast gridList rowDnL rowUpL 5020 20 = true := by decide +kernel
private theorem cellChk_25_2 : checkCellRangeFast gridList rowDnL rowUpL 5040 20 = true := by decide +kernel
private theorem cellChk_25_3 : checkCellRangeFast gridList rowDnL rowUpL 5060 20 = true := by decide +kernel
private theorem cellChk_25_4 : checkCellRangeFast gridList rowDnL rowUpL 5080 20 = true := by decide +kernel
private theorem cellChk_25_5 : checkCellRangeFast gridList rowDnL rowUpL 5100 20 = true := by decide +kernel
private theorem cellChk_25_6 : checkCellRangeFast gridList rowDnL rowUpL 5120 20 = true := by decide +kernel
private theorem cellChk_25_7 : checkCellRangeFast gridList rowDnL rowUpL 5140 20 = true := by decide +kernel
private theorem cellChk_25_8 : checkCellRangeFast gridList rowDnL rowUpL 5160 20 = true := by decide +kernel
private theorem cellChk_25_9 : checkCellRangeFast gridList rowDnL rowUpL 5180 20 = true := by decide +kernel

theorem cells_shard_25 : ∀ i : Fin 5569, 5000 ≤ i.val → i.val < 5200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 5020
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 5040
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 5060
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 5080
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 5100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 5120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 5140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 5160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 5180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_25_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
