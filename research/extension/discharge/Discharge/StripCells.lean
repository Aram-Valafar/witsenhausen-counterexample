import Discharge.StripCert.B0
import Discharge.StripCert.B1
import Discharge.StripCert.B2
import Discharge.StripCert.B3
import Discharge.StripCert.B4
import Discharge.StripCert.B5
import Discharge.StripCert.B6
import Discharge.StripCert.B7
import Discharge.StripCert.B8
import Discharge.StripCert.B9
import Discharge.StripCert.B10
import Discharge.StripCert.B11
import Discharge.StripCert.B12
import Discharge.StripCert.B13
import Discharge.StripCert.B14
import Discharge.StripCert.B15
import Discharge.StripCert.B16
import Discharge.StripCert.B17
import Discharge.StripCert.B18
import Discharge.StripCert.B19
import Discharge.StripCert.B20
import Discharge.StripCert.B21
import Discharge.StripCert.B22
import Discharge.StripCert.B23
import Discharge.StripCert.B24
import Discharge.StripCert.B25
import Discharge.StripCert.B26
import Discharge.StripCert.B27
import Discharge.StripCert.B28
import Discharge.StripCert.B29
import Discharge.StripCert.B30
import Discharge.StripCert.B31
import Discharge.StripCert.B32
import Discharge.StripCert.B33
import Discharge.StripCert.B34
import Discharge.StripCert.B35
import Discharge.StripCert.B36
import Discharge.StripCert.B37
import Discharge.StripCert.B38
import Discharge.StripCert.B39
import Discharge.StripCert.B40
import Discharge.StripCert.B41
import Discharge.StripCert.B42
import Discharge.StripCert.B43
import Discharge.StripCert.B44
import Discharge.StripCert.B45
import Discharge.StripCert.B46
import Discharge.StripCert.B47
import Discharge.StripCert.B48
import Discharge.StripCert.B49
import Discharge.StripCert.B50

namespace Witsenhausen.Anchor.Discharge.StripCells

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.StripCert

theorem cells (i : StripPrice.Index) : ∃ v p k, StripPrice.Cell i v p k := by
  rcases i with ⟨⟨b, hb⟩, j⟩
  match b, hb with
  | 0, _ => exact block_0 j
  | 1, _ => exact block_1 j
  | 2, _ => exact block_2 j
  | 3, _ => exact block_3 j
  | 4, _ => exact block_4 j
  | 5, _ => exact block_5 j
  | 6, _ => exact block_6 j
  | 7, _ => exact block_7 j
  | 8, _ => exact block_8 j
  | 9, _ => exact block_9 j
  | 10, _ => exact block_10 j
  | 11, _ => exact block_11 j
  | 12, _ => exact block_12 j
  | 13, _ => exact block_13 j
  | 14, _ => exact block_14 j
  | 15, _ => exact block_15 j
  | 16, _ => exact block_16 j
  | 17, _ => exact block_17 j
  | 18, _ => exact block_18 j
  | 19, _ => exact block_19 j
  | 20, _ => exact block_20 j
  | 21, _ => exact block_21 j
  | 22, _ => exact block_22 j
  | 23, _ => exact block_23 j
  | 24, _ => exact block_24 j
  | 25, _ => exact block_25 j
  | 26, _ => exact block_26 j
  | 27, _ => exact block_27 j
  | 28, _ => exact block_28 j
  | 29, _ => exact block_29 j
  | 30, _ => exact block_30 j
  | 31, _ => exact block_31 j
  | 32, _ => exact block_32 j
  | 33, _ => exact block_33 j
  | 34, _ => exact block_34 j
  | 35, _ => exact block_35 j
  | 36, _ => exact block_36 j
  | 37, _ => exact block_37 j
  | 38, _ => exact block_38 j
  | 39, _ => exact block_39 j
  | 40, _ => exact block_40 j
  | 41, _ => exact block_41 j
  | 42, _ => exact block_42 j
  | 43, _ => exact block_43 j
  | 44, _ => exact block_44 j
  | 45, _ => exact block_45 j
  | 46, _ => exact block_46 j
  | 47, _ => exact block_47 j
  | 48, _ => exact block_48 j
  | 49, _ => exact block_49 j
  | 50, _ => exact block_50 j
  | n + 51, hb => omega

end Witsenhausen.Anchor.Discharge.StripCells
