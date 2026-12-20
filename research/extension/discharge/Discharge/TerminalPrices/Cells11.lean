import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 11 (ticks 2200..2399, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_11_0 : checkCellRangeFast gridList rowDnL rowUpL 2200 20 = true := by decide +kernel
private theorem cellChk_11_1 : checkCellRangeFast gridList rowDnL rowUpL 2220 20 = true := by decide +kernel
private theorem cellChk_11_2 : checkCellRangeFast gridList rowDnL rowUpL 2240 20 = true := by decide +kernel
private theorem cellChk_11_3 : checkCellRangeFast gridList rowDnL rowUpL 2260 20 = true := by decide +kernel
private theorem cellChk_11_4 : checkCellRangeFast gridList rowDnL rowUpL 2280 20 = true := by decide +kernel
private theorem cellChk_11_5 : checkCellRangeFast gridList rowDnL rowUpL 2300 20 = true := by decide +kernel
private theorem cellChk_11_6 : checkCellRangeFast gridList rowDnL rowUpL 2320 20 = true := by decide +kernel
private theorem cellChk_11_7 : checkCellRangeFast gridList rowDnL rowUpL 2340 20 = true := by decide +kernel
private theorem cellChk_11_8 : checkCellRangeFast gridList rowDnL rowUpL 2360 20 = true := by decide +kernel
private theorem cellChk_11_9 : checkCellRangeFast gridList rowDnL rowUpL 2380 20 = true := by decide +kernel

theorem cells_shard_11 : ∀ i : Fin 5569, 2200 ≤ i.val → i.val < 2400 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 2220
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 2240
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 2260
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 2280
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 2300
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 2320
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 2340
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 2360
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 2380
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_11_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
