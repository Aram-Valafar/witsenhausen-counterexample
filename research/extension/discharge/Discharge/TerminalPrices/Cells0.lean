import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 0 (ticks 0..199, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_0_0 : checkCellRangeFast gridList rowDnL rowUpL 0 20 = true := by decide +kernel
private theorem cellChk_0_1 : checkCellRangeFast gridList rowDnL rowUpL 20 20 = true := by decide +kernel
private theorem cellChk_0_2 : checkCellRangeFast gridList rowDnL rowUpL 40 20 = true := by decide +kernel
private theorem cellChk_0_3 : checkCellRangeFast gridList rowDnL rowUpL 60 20 = true := by decide +kernel
private theorem cellChk_0_4 : checkCellRangeFast gridList rowDnL rowUpL 80 20 = true := by decide +kernel
private theorem cellChk_0_5 : checkCellRangeFast gridList rowDnL rowUpL 100 20 = true := by decide +kernel
private theorem cellChk_0_6 : checkCellRangeFast gridList rowDnL rowUpL 120 20 = true := by decide +kernel
private theorem cellChk_0_7 : checkCellRangeFast gridList rowDnL rowUpL 140 20 = true := by decide +kernel
private theorem cellChk_0_8 : checkCellRangeFast gridList rowDnL rowUpL 160 20 = true := by decide +kernel
private theorem cellChk_0_9 : checkCellRangeFast gridList rowDnL rowUpL 180 20 = true := by decide +kernel

theorem cells_shard_0 : ∀ i : Fin 5569, 0 ≤ i.val → i.val < 200 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 20
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 40
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 60
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 80
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 100
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 120
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 140
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 160
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 180
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_0_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
