import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 6 (ticks 1200..1399, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_6_0 : checkCellRangeFast gridList rowDnL rowUpL 1200 20 = true := by decide +kernel
private theorem cellChk_6_1 : checkCellRangeFast gridList rowDnL rowUpL 1220 20 = true := by decide +kernel
private theorem cellChk_6_2 : checkCellRangeFast gridList rowDnL rowUpL 1240 20 = true := by decide +kernel
private theorem cellChk_6_3 : checkCellRangeFast gridList rowDnL rowUpL 1260 20 = true := by decide +kernel
private theorem cellChk_6_4 : checkCellRangeFast gridList rowDnL rowUpL 1280 20 = true := by decide +kernel
private theorem cellChk_6_5 : checkCellRangeFast gridList rowDnL rowUpL 1300 20 = true := by decide +kernel
private theorem cellChk_6_6 : checkCellRangeFast gridList rowDnL rowUpL 1320 20 = true := by decide +kernel
private theorem cellChk_6_7 : checkCellRangeFast gridList rowDnL rowUpL 1340 20 = true := by decide +kernel
private theorem cellChk_6_8 : checkCellRangeFast gridList rowDnL rowUpL 1360 20 = true := by decide +kernel
private theorem cellChk_6_9 : checkCellRangeFast gridList rowDnL rowUpL 1380 20 = true := by decide +kernel

theorem cells_shard_6 : ∀ i : Fin 5569, 1200 ≤ i.val → i.val < 1400 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 1220
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 1240
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 1260
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 1280
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1300
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1320
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1340
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1360
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1380
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_6_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
