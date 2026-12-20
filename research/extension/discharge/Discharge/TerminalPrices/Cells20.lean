import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 20 (ticks 4000..4199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_20_0 : checkCellRangeFast gridList rowDnL rowUpL 4000 20 = true := by decide +kernel
private theorem cellChk_20_1 : checkCellRangeFast gridList rowDnL rowUpL 4020 20 = true := by decide +kernel
private theorem cellChk_20_2 : checkCellRangeFast gridList rowDnL rowUpL 4040 20 = true := by decide +kernel
private theorem cellChk_20_3 : checkCellRangeFast gridList rowDnL rowUpL 4060 20 = true := by decide +kernel
private theorem cellChk_20_4 : checkCellRangeFast gridList rowDnL rowUpL 4080 20 = true := by decide +kernel
private theorem cellChk_20_5 : checkCellRangeFast gridList rowDnL rowUpL 4100 20 = true := by decide +kernel
private theorem cellChk_20_6 : checkCellRangeFast gridList rowDnL rowUpL 4120 20 = true := by decide +kernel
private theorem cellChk_20_7 : checkCellRangeFast gridList rowDnL rowUpL 4140 20 = true := by decide +kernel
private theorem cellChk_20_8 : checkCellRangeFast gridList rowDnL rowUpL 4160 20 = true := by decide +kernel
private theorem cellChk_20_9 : checkCellRangeFast gridList rowDnL rowUpL 4180 20 = true := by decide +kernel

theorem cells_shard_20 : ∀ i : Fin 5569, 4000 ≤ i.val → i.val < 4200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 4020
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 4040
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 4060
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 4080
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 4100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 4120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 4140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 4160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 4180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_20_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
