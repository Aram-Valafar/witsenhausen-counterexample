import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 4 (ticks 800..999, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_4_0 : checkCellRangeFast gridList rowDnL rowUpL 800 20 = true := by decide +kernel
private theorem cellChk_4_1 : checkCellRangeFast gridList rowDnL rowUpL 820 20 = true := by decide +kernel
private theorem cellChk_4_2 : checkCellRangeFast gridList rowDnL rowUpL 840 20 = true := by decide +kernel
private theorem cellChk_4_3 : checkCellRangeFast gridList rowDnL rowUpL 860 20 = true := by decide +kernel
private theorem cellChk_4_4 : checkCellRangeFast gridList rowDnL rowUpL 880 20 = true := by decide +kernel
private theorem cellChk_4_5 : checkCellRangeFast gridList rowDnL rowUpL 900 20 = true := by decide +kernel
private theorem cellChk_4_6 : checkCellRangeFast gridList rowDnL rowUpL 920 20 = true := by decide +kernel
private theorem cellChk_4_7 : checkCellRangeFast gridList rowDnL rowUpL 940 20 = true := by decide +kernel
private theorem cellChk_4_8 : checkCellRangeFast gridList rowDnL rowUpL 960 20 = true := by decide +kernel
private theorem cellChk_4_9 : checkCellRangeFast gridList rowDnL rowUpL 980 20 = true := by decide +kernel

theorem cells_shard_4 : ∀ i : Fin 5569, 800 ≤ i.val → i.val < 1000 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 820
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 840
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 860
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 880
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 900
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 920
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 940
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 960
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 980
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_4_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
