import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.Grid

/-! Certified `TerminalGrid.Check` shard 19 (ticks 3800..3999, fast strict-List kernel checker). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

private theorem cellChk_19_0 : checkCellRangeFast gridList rowDnL rowUpL 3800 20 = true := by decide +kernel
private theorem cellChk_19_1 : checkCellRangeFast gridList rowDnL rowUpL 3820 20 = true := by decide +kernel
private theorem cellChk_19_2 : checkCellRangeFast gridList rowDnL rowUpL 3840 20 = true := by decide +kernel
private theorem cellChk_19_3 : checkCellRangeFast gridList rowDnL rowUpL 3860 20 = true := by decide +kernel
private theorem cellChk_19_4 : checkCellRangeFast gridList rowDnL rowUpL 3880 20 = true := by decide +kernel
private theorem cellChk_19_5 : checkCellRangeFast gridList rowDnL rowUpL 3900 20 = true := by decide +kernel
private theorem cellChk_19_6 : checkCellRangeFast gridList rowDnL rowUpL 3920 20 = true := by decide +kernel
private theorem cellChk_19_7 : checkCellRangeFast gridList rowDnL rowUpL 3940 20 = true := by decide +kernel
private theorem cellChk_19_8 : checkCellRangeFast gridList rowDnL rowUpL 3960 20 = true := by decide +kernel
private theorem cellChk_19_9 : checkCellRangeFast gridList rowDnL rowUpL 3980 20 = true := by decide +kernel

theorem cells_shard_19 : ∀ i : Fin 5569, 3800 ≤ i.val → i.val < 4000 →
    ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i hlo hhi
  by_cases h0 : i.val < 3820
  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 3840
    · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 3860
      · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 3880
        · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 3900
          · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 3920
            · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 3940
              · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 3960
                · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 3980
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_8 i (by omega) h8
                  · exact checkCellRangeFast_sound gridList_valid T_list_bounds cellChk_19_9 i (by omega) hhi

end Witsenhausen.Anchor.Discharge.TerminalPrices
