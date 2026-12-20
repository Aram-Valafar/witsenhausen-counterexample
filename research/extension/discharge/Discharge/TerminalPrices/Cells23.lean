import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 23 (ticks 4600..4799, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_23_0 : checkCellRangeFast gridList rowDnL rowUpL 4600 20 = true := by decide +kernel
private theorem cellChk_23_1 : checkCellRangeFast gridList rowDnL rowUpL 4620 20 = true := by decide +kernel
private theorem cellChk_23_2 : checkCellRangeFast gridList rowDnL rowUpL 4640 20 = true := by decide +kernel
private theorem cellChk_23_3 : checkCellRangeFast gridList rowDnL rowUpL 4660 20 = true := by decide +kernel
private theorem cellChk_23_4 : checkCellRangeFast gridList rowDnL rowUpL 4680 20 = true := by decide +kernel
private theorem cellChk_23_5 : checkCellRangeFast gridList rowDnL rowUpL 4700 20 = true := by decide +kernel
private theorem cellChk_23_6 : checkCellRangeFast gridList rowDnL rowUpL 4720 20 = true := by decide +kernel
private theorem cellChk_23_7 : checkCellRangeFast gridList rowDnL rowUpL 4740 20 = true := by decide +kernel
private theorem cellChk_23_8 : checkCellRangeFast gridList rowDnL rowUpL 4760 20 = true := by decide +kernel
private theorem cellChk_23_9 : checkCellRangeFast gridList rowDnL rowUpL 4780 20 = true := by decide +kernel

theorem cells_shard_23 : ∀ i : Fin 5569, 4600 ≤ i.val → i.val < 4800 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 4620
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 4640
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 4660
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 4680
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 4700
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 4720
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 4740
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 4760
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 4780
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_23_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
