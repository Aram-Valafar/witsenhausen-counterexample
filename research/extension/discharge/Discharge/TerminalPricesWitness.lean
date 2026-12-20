import Discharge.TerminalPrices.Data
import Discharge.TerminalPrices.RefsAll
import Discharge.TerminalPrices.CloseFar
import Discharge.TerminalPrices.Master0
import Discharge.TerminalPrices.Master1
import Discharge.TerminalPrices.Master2
import Discharge.TerminalPrices.Master3
import Discharge.TerminalPrices.Master4
import Discharge.TerminalPrices.Master5
import Discharge.TerminalPrices.Master6
import Discharge.TerminalPrices.Master7
import Discharge.TerminalPrices.Cells0
import Discharge.TerminalPrices.Cells1
import Discharge.TerminalPrices.Cells2
import Discharge.TerminalPrices.Cells3
import Discharge.TerminalPrices.Cells4
import Discharge.TerminalPrices.Cells5
import Discharge.TerminalPrices.Cells6
import Discharge.TerminalPrices.Cells7
import Discharge.TerminalPrices.Cells8
import Discharge.TerminalPrices.Cells9
import Discharge.TerminalPrices.Cells10
import Discharge.TerminalPrices.Cells11
import Discharge.TerminalPrices.Cells12
import Discharge.TerminalPrices.Cells13
import Discharge.TerminalPrices.Cells14
import Discharge.TerminalPrices.Cells15
import Discharge.TerminalPrices.Cells16
import Discharge.TerminalPrices.Cells17
import Discharge.TerminalPrices.Cells18
import Discharge.TerminalPrices.Cells19
import Discharge.TerminalPrices.Cells20
import Discharge.TerminalPrices.Cells21
import Discharge.TerminalPrices.Cells22
import Discharge.TerminalPrices.Cells23
import Discharge.TerminalPrices.Cells24
import Discharge.TerminalPrices.Cells25
import Discharge.TerminalPrices.Cells26
import Discharge.TerminalPrices.Cells27

/-! Complete witness & proof for all 4 open leaves of `LocationCells.prices`:
    - `T : TerminalGrid.Samples`
    - `rows_close` (`LocationCells.prices.table.rows/∀.close/∀.r`)
    - `rows_lines` (`LocationCells.prices.table.rows/∀.lines`)
    - `rows_far`   (`LocationCells.prices.table.rows/∀.far`)
    - `cells`      (`LocationCells.prices.cells`, all 5,569 ticks) -/

open Set Real

namespace Witsenhausen.Anchor.Discharge.TerminalPricesWitness

open Witsenhausen.Anchor Witsenhausen.Anchor.TerminalGrid
open Witsenhausen.Anchor.Discharge.TerminalPrices

noncomputable abbrev T : TerminalGrid.Samples := TerminalPrices.T

private theorem masters_all : ∀ p : Fin 72,
    let M : ℝ := (knotNum (masterIdx.getD p.val 0) : ℝ) / 48
    let v : Prices := fun j => ((masterRows.getD p.val #[]).getD j.val 0 : ℝ) / TriplesCert.S
    (∀ j : Fin 205, ∃ S₁ S₂ : Line, S₁.agrees M ∧ S₂.agrees M ∧
      ∃ t ∈ Icc (0 : ℝ) 1, slope j = (1 - t) * S₁.rate + t * S₂.rate ∧
        v j ≤ (1 - t) * S₁.height + t * S₂.height) ∧
    (∀ j : Fin 205, v j ≤ 9.5 * slope j) := by
  intro p
  by_cases h0 : p.val < 9
  · exact master_shard_0 allRefs_valid p (by omega) h0
  · 
    by_cases h1 : p.val < 18
    · exact master_shard_1 allRefs_valid p (by omega) h1
    · 
      by_cases h2 : p.val < 27
      · exact master_shard_2 allRefs_valid p (by omega) h2
      · 
        by_cases h3 : p.val < 36
        · exact master_shard_3 allRefs_valid p (by omega) h3
        · 
          by_cases h4 : p.val < 45
          · exact master_shard_4 allRefs_valid p (by omega) h4
          · 
            by_cases h5 : p.val < 54
            · exact master_shard_5 allRefs_valid p (by omega) h5
            · 
              by_cases h6 : p.val < 63
              · exact master_shard_6 allRefs_valid p (by omega) h6
              · exact master_shard_7 allRefs_valid p (by omega) p.isLt

theorem rows_close : ∀ i : Fin 289, ∀ d ∈ Icc (43 / 8 : ℝ) 6, ∀ j : Fin 205,
    T i j ≤ Binary.short 0.362 (TerminalGrid.knot i) d + TerminalGrid.slope j * d :=
  TerminalPrices.rows_close

theorem rows_lines : ∀ i : Fin 289, ∀ j : Fin 205,
    ∃ S₁ S₂ : TerminalGrid.Line, S₁.agrees (TerminalGrid.knot i) ∧ S₂.agrees (TerminalGrid.knot i) ∧
    ∃ t ∈ Icc (0 : ℝ) 1, TerminalGrid.slope j = (1 - t) * S₁.rate + t * S₂.rate ∧
      T i j ≤ (1 - t) * S₁.height + t * S₂.height :=
  (lift_from_masters masters_all).1

theorem rows_far : ∀ i : Fin 289, ∀ j : Fin 205, T i j ≤ 9.5 * TerminalGrid.slope j :=
  (lift_from_masters masters_all).2

theorem cells : ∀ i : Fin 5569, ∃ C : TerminalGrid.Cell, TerminalGrid.Check T i C := by
  intro i
  by_cases h0 : i.val < 200
  · exact cells_shard_0 i (by omega) h0
  · 
    by_cases h1 : i.val < 400
    · exact cells_shard_1 i (by omega) h1
    · 
      by_cases h2 : i.val < 600
      · exact cells_shard_2 i (by omega) h2
      · 
        by_cases h3 : i.val < 800
        · exact cells_shard_3 i (by omega) h3
        · 
          by_cases h4 : i.val < 1000
          · exact cells_shard_4 i (by omega) h4
          · 
            by_cases h5 : i.val < 1200
            · exact cells_shard_5 i (by omega) h5
            · 
              by_cases h6 : i.val < 1400
              · exact cells_shard_6 i (by omega) h6
              · 
                by_cases h7 : i.val < 1600
                · exact cells_shard_7 i (by omega) h7
                · 
                  by_cases h8 : i.val < 1800
                  · exact cells_shard_8 i (by omega) h8
                  · 
                    by_cases h9 : i.val < 2000
                    · exact cells_shard_9 i (by omega) h9
                    · 
                      by_cases h10 : i.val < 2200
                      · exact cells_shard_10 i (by omega) h10
                      · 
                        by_cases h11 : i.val < 2400
                        · exact cells_shard_11 i (by omega) h11
                        · 
                          by_cases h12 : i.val < 2600
                          · exact cells_shard_12 i (by omega) h12
                          · 
                            by_cases h13 : i.val < 2800
                            · exact cells_shard_13 i (by omega) h13
                            · 
                              by_cases h14 : i.val < 3000
                              · exact cells_shard_14 i (by omega) h14
                              · 
                                by_cases h15 : i.val < 3200
                                · exact cells_shard_15 i (by omega) h15
                                · 
                                  by_cases h16 : i.val < 3400
                                  · exact cells_shard_16 i (by omega) h16
                                  · 
                                    by_cases h17 : i.val < 3600
                                    · exact cells_shard_17 i (by omega) h17
                                    · 
                                      by_cases h18 : i.val < 3800
                                      · exact cells_shard_18 i (by omega) h18
                                      · 
                                        by_cases h19 : i.val < 4000
                                        · exact cells_shard_19 i (by omega) h19
                                        · 
                                          by_cases h20 : i.val < 4200
                                          · exact cells_shard_20 i (by omega) h20
                                          · 
                                            by_cases h21 : i.val < 4400
                                            · exact cells_shard_21 i (by omega) h21
                                            · 
                                              by_cases h22 : i.val < 4600
                                              · exact cells_shard_22 i (by omega) h22
                                              · 
                                                by_cases h23 : i.val < 4800
                                                · exact cells_shard_23 i (by omega) h23
                                                · 
                                                  by_cases h24 : i.val < 5000
                                                  · exact cells_shard_24 i (by omega) h24
                                                  · 
                                                    by_cases h25 : i.val < 5200
                                                    · exact cells_shard_25 i (by omega) h25
                                                    · 
                                                      by_cases h26 : i.val < 5400
                                                      · exact cells_shard_26 i (by omega) h26
                                                      · exact cells_shard_27 i (by omega) i.isLt

end Witsenhausen.Anchor.Discharge.TerminalPricesWitness
