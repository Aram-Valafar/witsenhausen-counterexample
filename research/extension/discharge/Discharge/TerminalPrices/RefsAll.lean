import Discharge.TerminalPrices.Refs0
import Discharge.TerminalPrices.Refs1
import Discharge.TerminalPrices.Refs2
import Discharge.TerminalPrices.Refs3
import Discharge.TerminalPrices.Refs4
import Discharge.TerminalPrices.Refs5
import Discharge.TerminalPrices.Refs6
import Discharge.TerminalPrices.Refs7
import Discharge.TerminalPrices.Refs8
import Discharge.TerminalPrices.Refs9
import Discharge.TerminalPrices.Refs10
import Discharge.TerminalPrices.Refs11
import Discharge.TerminalPrices.Refs12
import Discharge.TerminalPrices.Refs13
import Discharge.TerminalPrices.Refs14
import Discharge.TerminalPrices.Refs15
import Discharge.TerminalPrices.Refs16
import Discharge.TerminalPrices.Refs17
import Discharge.TerminalPrices.Refs18
import Discharge.TerminalPrices.Refs19
import Discharge.TerminalPrices.Refs20
import Discharge.TerminalPrices.Refs21
import Discharge.TerminalPrices.Refs22
import Discharge.TerminalPrices.Refs23
import Discharge.TerminalPrices.Refs24
import Discharge.TerminalPrices.Refs25
import Discharge.TerminalPrices.Refs26
import Discharge.TerminalPrices.Refs27

/-! Combines all 56 `TRefSpec.Valid` certificates into `allRefs_valid`. -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert

set_option maxRecDepth 4096

theorem allRefs_valid : ∀ k, k < allRefs.size →
    (allRefs.getD k ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid := by
  intro k hk
  have hk56 : k < 56 := by exact hk
  match k with
  | 0 => exact ref_0_valid
  | 1 => exact ref_1_valid
  | 2 => exact ref_2_valid
  | 3 => exact ref_3_valid
  | 4 => exact ref_4_valid
  | 5 => exact ref_5_valid
  | 6 => exact ref_6_valid
  | 7 => exact ref_7_valid
  | 8 => exact ref_8_valid
  | 9 => exact ref_9_valid
  | 10 => exact ref_10_valid
  | 11 => exact ref_11_valid
  | 12 => exact ref_12_valid
  | 13 => exact ref_13_valid
  | 14 => exact ref_14_valid
  | 15 => exact ref_15_valid
  | 16 => exact ref_16_valid
  | 17 => exact ref_17_valid
  | 18 => exact ref_18_valid
  | 19 => exact ref_19_valid
  | 20 => exact ref_20_valid
  | 21 => exact ref_21_valid
  | 22 => exact ref_22_valid
  | 23 => exact ref_23_valid
  | 24 => exact ref_24_valid
  | 25 => exact ref_25_valid
  | 26 => exact ref_26_valid
  | 27 => exact ref_27_valid
  | 28 => exact ref_28_valid
  | 29 => exact ref_29_valid
  | 30 => exact ref_30_valid
  | 31 => exact ref_31_valid
  | 32 => exact ref_32_valid
  | 33 => exact ref_33_valid
  | 34 => exact ref_34_valid
  | 35 => exact ref_35_valid
  | 36 => exact ref_36_valid
  | 37 => exact ref_37_valid
  | 38 => exact ref_38_valid
  | 39 => exact ref_39_valid
  | 40 => exact ref_40_valid
  | 41 => exact ref_41_valid
  | 42 => exact ref_42_valid
  | 43 => exact ref_43_valid
  | 44 => exact ref_44_valid
  | 45 => exact ref_45_valid
  | 46 => exact ref_46_valid
  | 47 => exact ref_47_valid
  | 48 => exact ref_48_valid
  | 49 => exact ref_49_valid
  | 50 => exact ref_50_valid
  | 51 => exact ref_51_valid
  | 52 => exact ref_52_valid
  | 53 => exact ref_53_valid
  | 54 => exact ref_54_valid
  | 55 => exact ref_55_valid
  | n + 56 => omega

end Witsenhausen.Anchor.Discharge.TerminalPrices
