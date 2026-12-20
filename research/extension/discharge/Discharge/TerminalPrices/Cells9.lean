import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 9 (ticks 1800..1999, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_9_0 : checkCellRangeFast gridList rowDnL rowUpL 1800 20 = true := by decide +kernel
private theorem cellChk_9_1 : checkCellRangeFast gridList rowDnL rowUpL 1820 20 = true := by decide +kernel
private theorem cellChk_9_2 : checkCellRangeFast gridList rowDnL rowUpL 1840 20 = true := by decide +kernel
private theorem cellChk_9_3 : checkCellRangeFast gridList rowDnL rowUpL 1860 20 = true := by decide +kernel
private theorem cellChk_9_4 : checkCellRangeFast gridList rowDnL rowUpL 1880 20 = true := by decide +kernel
private theorem cellChk_9_5 : checkCellRangeFast gridList rowDnL rowUpL 1900 20 = true := by decide +kernel
private theorem cellChk_9_6 : checkCellRangeFast gridList rowDnL rowUpL 1920 20 = true := by decide +kernel
private theorem cellChk_9_7 : checkCellRangeFast gridList rowDnL rowUpL 1940 20 = true := by decide +kernel
private theorem cellChk_9_8 : checkCellRangeFast gridList rowDnL rowUpL 1960 20 = true := by decide +kernel
private theorem cellChk_9_9 : checkCellRangeFast gridList rowDnL rowUpL 1980 20 = true := by decide +kernel

theorem cells_shard_9 : ∀ i : Fin 5569, 1800 ≤ i.val → i.val < 2000 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 1820
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 1840
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 1860
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 1880
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1900
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1920
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1940
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1960
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1980
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_9_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
