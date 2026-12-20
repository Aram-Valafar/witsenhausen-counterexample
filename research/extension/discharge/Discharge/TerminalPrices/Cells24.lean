import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 24 (ticks 4800..4999, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_24_0 : checkCellRangeFast gridList rowDnL rowUpL 4800 20 = true := by decide +kernel
private theorem cellChk_24_1 : checkCellRangeFast gridList rowDnL rowUpL 4820 20 = true := by decide +kernel
private theorem cellChk_24_2 : checkCellRangeFast gridList rowDnL rowUpL 4840 20 = true := by decide +kernel
private theorem cellChk_24_3 : checkCellRangeFast gridList rowDnL rowUpL 4860 20 = true := by decide +kernel
private theorem cellChk_24_4 : checkCellRangeFast gridList rowDnL rowUpL 4880 20 = true := by decide +kernel
private theorem cellChk_24_5 : checkCellRangeFast gridList rowDnL rowUpL 4900 20 = true := by decide +kernel
private theorem cellChk_24_6 : checkCellRangeFast gridList rowDnL rowUpL 4920 20 = true := by decide +kernel
private theorem cellChk_24_7 : checkCellRangeFast gridList rowDnL rowUpL 4940 20 = true := by decide +kernel
private theorem cellChk_24_8 : checkCellRangeFast gridList rowDnL rowUpL 4960 20 = true := by decide +kernel
private theorem cellChk_24_9 : checkCellRangeFast gridList rowDnL rowUpL 4980 20 = true := by decide +kernel

theorem cells_shard_24 : ∀ i : Fin 5569, 4800 ≤ i.val → i.val < 5000 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 4820
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 4840
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 4860
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 4880
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 4900
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 4920
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 4940
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 4960
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 4980
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_24_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
