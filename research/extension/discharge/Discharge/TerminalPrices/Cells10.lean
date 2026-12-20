import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 10 (ticks 2000..2199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_10_0 : checkCellRangeFast gridList rowDnL rowUpL 2000 20 = true := by decide +kernel
private theorem cellChk_10_1 : checkCellRangeFast gridList rowDnL rowUpL 2020 20 = true := by decide +kernel
private theorem cellChk_10_2 : checkCellRangeFast gridList rowDnL rowUpL 2040 20 = true := by decide +kernel
private theorem cellChk_10_3 : checkCellRangeFast gridList rowDnL rowUpL 2060 20 = true := by decide +kernel
private theorem cellChk_10_4 : checkCellRangeFast gridList rowDnL rowUpL 2080 20 = true := by decide +kernel
private theorem cellChk_10_5 : checkCellRangeFast gridList rowDnL rowUpL 2100 20 = true := by decide +kernel
private theorem cellChk_10_6 : checkCellRangeFast gridList rowDnL rowUpL 2120 20 = true := by decide +kernel
private theorem cellChk_10_7 : checkCellRangeFast gridList rowDnL rowUpL 2140 20 = true := by decide +kernel
private theorem cellChk_10_8 : checkCellRangeFast gridList rowDnL rowUpL 2160 20 = true := by decide +kernel
private theorem cellChk_10_9 : checkCellRangeFast gridList rowDnL rowUpL 2180 20 = true := by decide +kernel

theorem cells_shard_10 : ∀ i : Fin 5569, 2000 ≤ i.val → i.val < 2200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 2020
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 2040
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 2060
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 2080
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 2100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 2120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 2140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 2160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 2180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_10_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
