import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 14 (ticks 2800..2999, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_14_0 : checkCellRangeFast gridList rowDnL rowUpL 2800 20 = true := by decide +kernel
private theorem cellChk_14_1 : checkCellRangeFast gridList rowDnL rowUpL 2820 20 = true := by decide +kernel
private theorem cellChk_14_2 : checkCellRangeFast gridList rowDnL rowUpL 2840 20 = true := by decide +kernel
private theorem cellChk_14_3 : checkCellRangeFast gridList rowDnL rowUpL 2860 20 = true := by decide +kernel
private theorem cellChk_14_4 : checkCellRangeFast gridList rowDnL rowUpL 2880 20 = true := by decide +kernel
private theorem cellChk_14_5 : checkCellRangeFast gridList rowDnL rowUpL 2900 20 = true := by decide +kernel
private theorem cellChk_14_6 : checkCellRangeFast gridList rowDnL rowUpL 2920 20 = true := by decide +kernel
private theorem cellChk_14_7 : checkCellRangeFast gridList rowDnL rowUpL 2940 20 = true := by decide +kernel
private theorem cellChk_14_8 : checkCellRangeFast gridList rowDnL rowUpL 2960 20 = true := by decide +kernel
private theorem cellChk_14_9 : checkCellRangeFast gridList rowDnL rowUpL 2980 20 = true := by decide +kernel

theorem cells_shard_14 : ∀ i : Fin 5569, 2800 ≤ i.val → i.val < 3000 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 2820
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 2840
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 2860
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 2880
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 2900
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 2920
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 2940
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 2960
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 2980
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_14_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
