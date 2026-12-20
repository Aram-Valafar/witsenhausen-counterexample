import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 5 (ticks 1000..1199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_5_0 : checkCellRangeFast gridList rowDnL rowUpL 1000 20 = true := by decide +kernel
private theorem cellChk_5_1 : checkCellRangeFast gridList rowDnL rowUpL 1020 20 = true := by decide +kernel
private theorem cellChk_5_2 : checkCellRangeFast gridList rowDnL rowUpL 1040 20 = true := by decide +kernel
private theorem cellChk_5_3 : checkCellRangeFast gridList rowDnL rowUpL 1060 20 = true := by decide +kernel
private theorem cellChk_5_4 : checkCellRangeFast gridList rowDnL rowUpL 1080 20 = true := by decide +kernel
private theorem cellChk_5_5 : checkCellRangeFast gridList rowDnL rowUpL 1100 20 = true := by decide +kernel
private theorem cellChk_5_6 : checkCellRangeFast gridList rowDnL rowUpL 1120 20 = true := by decide +kernel
private theorem cellChk_5_7 : checkCellRangeFast gridList rowDnL rowUpL 1140 20 = true := by decide +kernel
private theorem cellChk_5_8 : checkCellRangeFast gridList rowDnL rowUpL 1160 20 = true := by decide +kernel
private theorem cellChk_5_9 : checkCellRangeFast gridList rowDnL rowUpL 1180 20 = true := by decide +kernel

theorem cells_shard_5 : ∀ i : Fin 5569, 1000 ≤ i.val → i.val < 1200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 1020
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 1040
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 1060
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 1080
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_5_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
