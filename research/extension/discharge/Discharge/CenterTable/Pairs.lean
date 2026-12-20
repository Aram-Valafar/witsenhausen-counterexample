import Discharge.CenterTable.Pairs.P0
import Discharge.CenterTable.Pairs.P1
import Discharge.CenterTable.Pairs.P2
import Discharge.CenterTable.Pairs.P3
import Discharge.CenterTable.Pairs.P4
import Discharge.CenterTable.Pairs.P5
import Discharge.CenterTable.Pairs.P6
import Discharge.CenterTable.Pairs.P7
import Discharge.CenterTable.Pairs.P8
import Discharge.CenterTable.Pairs.P9
import Discharge.CenterTable.Pairs.P10
import Discharge.CenterTable.Pairs.P11
import Discharge.CenterTable.Pairs.P12
import Discharge.CenterTable.Pairs.P13
import Discharge.CenterTable.Pairs.P14
import Discharge.CenterTable.Pairs.P15
import Discharge.CenterTable.Pairs.P16
import Discharge.CenterTable.Pairs.P17
import Discharge.CenterTable.Pairs.P18
import Discharge.CenterTable.Pairs.P19
import Discharge.CenterTable.Pairs.P20
import Discharge.CenterTable.Pairs.P21
import Discharge.CenterTable.Pairs.P22
import Discharge.CenterTable.Pairs.P23
import Discharge.CenterTable.Pairs.P24
import Discharge.CenterTable.Pairs.P25
import Discharge.CenterTable.Pairs.P26
import Discharge.CenterTable.Pairs.P27
import Discharge.CenterTable.Pairs.P28
import Discharge.CenterTable.Pairs.P29
import Discharge.CenterTable.Pairs.P30
import Discharge.CenterTable.Pairs.P31
import Discharge.CenterTable.Pairs.P32
import Discharge.CenterTable.Pairs.P33
import Discharge.CenterTable.Pairs.P34
import Discharge.CenterTable.Pairs.P35
import Discharge.CenterTable.Pairs.P36
import Discharge.CenterTable.Pairs.P37
import Discharge.CenterTable.Pairs.P38
import Discharge.CenterTable.Pairs.P39
import Discharge.CenterTable.Pairs.P40
import Discharge.CenterTable.Pairs.P41
import Discharge.CenterTable.Pairs.P42
import Discharge.CenterTable.Pairs.P43
import Discharge.CenterTable.Pairs.P44
import Discharge.CenterTable.Pairs.P45
import Discharge.CenterTable.Pairs.P46
import Discharge.CenterTable.Pairs.P47
import Discharge.CenterTable.Pairs.P48
import Discharge.CenterTable.Pairs.P49
import Discharge.CenterTable.Pairs.P50
import Discharge.CenterTable.Pairs.P51
import Discharge.CenterTable.Pairs.P52
import Discharge.CenterTable.Pairs.P53
import Discharge.CenterTable.Pairs.P54
import Discharge.CenterTable.Pairs.P55
import Discharge.CenterTable.Pairs.P56
import Discharge.CenterTable.Pairs.P57
import Discharge.CenterTable.Pairs.P58
import Discharge.CenterTable.Pairs.P59
import Discharge.CenterTable.Pairs.P60
import Discharge.CenterTable.Pairs.P61
import Discharge.CenterTable.Pairs.P62
import Discharge.CenterTable.Pairs.P63
import Discharge.CenterTable.StartEnd

/-! Complete proof of `pair_valid` (all 12 `pair.*` leaves of `CGrid.Checks D`). -/

open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem pairs_blk_15_28 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 15 * 32 ≤ i.i.val) (hi1 : i.i.val < 16 * 32)
    (hmj0 : 28 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 29 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_4007 : i.j.val < 16
  ·
    by_cases h_3827 : j.j.val < 16
    ·
      by_cases h_3807 : i.i.val < 496
      ·
        exact pairs_sub_343 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_3806 : 1663 - j.i.val < 912
        ·
          by_cases h_3804 : i.j.val < 8
          ·
            by_cases h_3276 : j.j.val < 8
            ·
              by_cases h_3236 : i.i.val < 504
              ·
                exact pairs_sub_344 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_3235 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_345 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_3234 : i.j.val < 4
                  ·
                    by_cases h_2696 : j.j.val < 4
                    ·
                      exact pairs_sub_346 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_347 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_348 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_349 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_350 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_351 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_352 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_353 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_16_27 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 16 * 32 ≤ i.i.val) (hi1 : i.i.val < 17 * 32)
    (hmj0 : 27 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 28 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_18087 : i.j.val < 16
  ·
    by_cases h_17247 : j.j.val < 16
    ·
      by_cases h_17201 : i.i.val < 528
      ·
        by_cases h_5695 : 1663 - j.i.val < 880
        ·
          exact pairs_sub_365 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_5694 : i.j.val < 8
          ·
            by_cases h_5406 : j.j.val < 8
            ·
              by_cases h_5380 : i.i.val < 520
              ·
                exact pairs_sub_366 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_5379 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_367 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_368 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_369 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_370 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_17200 : 1663 - j.i.val < 880
        ·
          exact pairs_sub_371 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_17199 : i.j.val < 8
          ·
            by_cases h_12945 : j.j.val < 8
            ·
              by_cases h_12687 : i.i.val < 536
              ·
                by_cases h_9939 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_372 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_9938 : i.j.val < 4
                  ·
                    by_cases h_8818 : j.j.val < 4
                    ·
                      by_cases h_8192 : i.i.val < 532
                      ·
                        exact pairs_sub_373 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_374 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_375 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_9937 : j.j.val < 4
                    ·
                      exact pairs_sub_376 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_377 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_12686 : 1663 - j.i.val < 888
                ·
                  by_cases h_12240 : i.j.val < 4
                  ·
                    by_cases h_11402 : j.j.val < 4
                    ·
                      by_cases h_10930 : i.i.val < 540
                      ·
                        exact pairs_sub_378 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_379 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_380 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_381 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_382 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_383 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_17198 : j.j.val < 8
            ·
              by_cases h_17102 : i.i.val < 536
              ·
                by_cases h_14142 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_384 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_14141 : i.j.val < 12
                  ·
                    exact pairs_sub_385 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_386 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_17101 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_387 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_17100 : i.j.val < 12
                  ·
                    exact pairs_sub_388 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_17099 : j.j.val < 4
                    ·
                      by_cases h_16659 : i.i.val < 540
                      ·
                        exact pairs_sub_389 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_390 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_391 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_392 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_393 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_394 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_16_28 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 16 * 32 ≤ i.i.val) (hi1 : i.i.val < 17 * 32)
    (hmj0 : 28 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 29 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_49492 : i.j.val < 16
  ·
    by_cases h_39956 : j.j.val < 16
    ·
      by_cases h_39844 : i.i.val < 528
      ·
        by_cases h_34750 : 1663 - j.i.val < 912
        ·
          by_cases h_34748 : i.j.val < 8
          ·
            by_cases h_27566 : j.j.val < 8
            ·
              by_cases h_27172 : i.i.val < 520
              ·
                by_cases h_23236 : 1663 - j.i.val < 904
                ·
                  by_cases h_19238 : i.j.val < 4
                  ·
                    exact pairs_sub_395 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_396 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_23235 : i.j.val < 4
                  ·
                    by_cases h_21493 : j.j.val < 4
                    ·
                      by_cases h_20469 : i.i.val < 516
                      ·
                        exact pairs_sub_397 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_398 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_21492 : i.i.val < 516
                      ·
                        exact pairs_sub_399 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_400 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_23234 : j.j.val < 4
                    ·
                      by_cases h_22590 : i.i.val < 516
                      ·
                        exact pairs_sub_401 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_402 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_403 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_27171 : 1663 - j.i.val < 904
                ·
                  by_cases h_26623 : i.j.val < 4
                  ·
                    by_cases h_25223 : j.j.val < 4
                    ·
                      by_cases h_24401 : i.i.val < 524
                      ·
                        exact pairs_sub_404 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_405 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_406 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_26622 : j.j.val < 4
                    ·
                      by_cases h_26170 : i.i.val < 524
                      ·
                        exact pairs_sub_407 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_408 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_409 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_410 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_411 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_34747 : j.j.val < 8
            ·
              by_cases h_34593 : i.i.val < 520
              ·
                by_cases h_29889 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_412 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_29888 : i.j.val < 12
                  ·
                    by_cases h_29178 : j.j.val < 4
                    ·
                      by_cases h_28726 : i.i.val < 516
                      ·
                        exact pairs_sub_413 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_414 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_415 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_416 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_34592 : 1663 - j.i.val < 904
                ·
                  by_cases h_31388 : i.j.val < 12
                  ·
                    by_cases h_30912 : j.j.val < 4
                    ·
                      exact pairs_sub_417 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_418 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_419 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_34591 : i.j.val < 12
                  ·
                    by_cases h_32495 : j.j.val < 4
                    ·
                      exact pairs_sub_420 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_421 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_34590 : j.j.val < 4
                    ·
                      by_cases h_33742 : i.i.val < 524
                      ·
                        exact pairs_sub_422 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_423 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_424 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_425 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_426 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_39843 : 1663 - j.i.val < 912
        ·
          by_cases h_39841 : i.j.val < 8
          ·
            by_cases h_35687 : j.j.val < 8
            ·
              exact pairs_sub_427 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_428 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_39840 : j.j.val < 8
            ·
              by_cases h_39564 : i.i.val < 536
              ·
                by_cases h_38994 : 1663 - j.i.val < 904
                ·
                  by_cases h_38372 : i.j.val < 12
                  ·
                    by_cases h_36638 : j.j.val < 4
                    ·
                      exact pairs_sub_429 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_430 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_38371 : j.j.val < 4
                    ·
                      by_cases h_37745 : i.i.val < 532
                      ·
                        exact pairs_sub_431 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_432 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_433 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_434 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_435 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_436 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_437 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_438 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_49491 : j.j.val < 16
    ·
      by_cases h_49463 : i.i.val < 528
      ·
        by_cases h_41145 : 1663 - j.i.val < 912
        ·
          by_cases h_41143 : i.j.val < 24
          ·
            by_cases h_41055 : j.j.val < 8
            ·
              by_cases h_41031 : i.i.val < 520
              ·
                exact pairs_sub_439 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_440 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_441 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_442 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_443 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_49462 : 1663 - j.i.val < 912
        ·
          by_cases h_49460 : i.j.val < 24
          ·
            by_cases h_49144 : j.j.val < 8
            ·
              by_cases h_48926 : i.i.val < 536
              ·
                by_cases h_44246 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_444 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_44245 : i.j.val < 20
                  ·
                    by_cases h_43811 : j.j.val < 4
                    ·
                      by_cases h_42959 : i.i.val < 532
                      ·
                        exact pairs_sub_445 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_446 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_447 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_448 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_48925 : 1663 - j.i.val < 904
                ·
                  by_cases h_46329 : i.j.val < 20
                  ·
                    by_cases h_46033 : j.j.val < 4
                    ·
                      by_cases h_45357 : i.i.val < 540
                      ·
                        exact pairs_sub_449 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_450 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_451 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_452 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_48924 : i.j.val < 20
                  ·
                    by_cases h_47260 : j.j.val < 4
                    ·
                      exact pairs_sub_453 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_454 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_48923 : j.j.val < 4
                    ·
                      by_cases h_48287 : i.i.val < 540
                      ·
                        exact pairs_sub_455 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_456 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_457 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_458 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_459 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_460 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_461 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_17_26 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 17 * 32 ≤ i.i.val) (hi1 : i.i.val < 18 * 32)
    (hmj0 : 26 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 27 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_58334 : i.j.val < 16
  ·
    by_cases h_57994 : j.j.val < 16
    ·
      by_cases h_57948 : i.i.val < 560
      ·
        exact pairs_sub_471 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_57947 : 1663 - j.i.val < 848
        ·
          exact pairs_sub_472 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_57946 : i.j.val < 8
          ·
            by_cases h_55940 : j.j.val < 8
            ·
              by_cases h_55804 : i.i.val < 568
              ·
                by_cases h_52576 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_473 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_52575 : i.j.val < 4
                  ·
                    by_cases h_51919 : j.j.val < 4
                    ·
                      by_cases h_51635 : i.i.val < 564
                      ·
                        exact pairs_sub_474 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_475 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_476 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_477 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_55803 : 1663 - j.i.val < 856
                ·
                  by_cases h_54137 : i.j.val < 4
                  ·
                    by_cases h_53621 : j.j.val < 4
                    ·
                      exact pairs_sub_478 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_479 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_480 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_55802 : i.j.val < 4
                  ·
                    exact pairs_sub_481 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_55801 : j.j.val < 4
                    ·
                      exact pairs_sub_482 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_483 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_484 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_57945 : j.j.val < 8
            ·
              by_cases h_57899 : i.i.val < 568
              ·
                exact pairs_sub_485 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_57898 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_486 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_57897 : i.j.val < 12
                  ·
                    exact pairs_sub_487 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_488 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_489 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_490 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_491 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_17_27 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 17 * 32 ≤ i.i.val) (hi1 : i.i.val < 18 * 32)
    (hmj0 : 27 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 28 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_95749 : i.j.val < 16
  ·
    by_cases h_76397 : j.j.val < 16
    ·
      by_cases h_75945 : i.i.val < 560
      ·
        by_cases h_69421 : 1663 - j.i.val < 880
        ·
          by_cases h_65761 : i.j.val < 8
          ·
            by_cases h_63359 : j.j.val < 8
            ·
              by_cases h_63179 : i.i.val < 552
              ·
                by_cases h_60535 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_492 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_60534 : i.j.val < 4
                  ·
                    by_cases h_59902 : j.j.val < 4
                    ·
                      exact pairs_sub_493 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_494 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_495 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_63178 : 1663 - j.i.val < 872
                ·
                  by_cases h_62840 : i.j.val < 4
                  ·
                    by_cases h_62002 : j.j.val < 4
                    ·
                      by_cases h_61616 : i.i.val < 556
                      ·
                        exact pairs_sub_496 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_497 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_498 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_499 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_500 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_501 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_65760 : j.j.val < 8
            ·
              by_cases h_65700 : i.i.val < 552
              ·
                exact pairs_sub_502 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_65699 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_503 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_65698 : i.j.val < 12
                  ·
                    exact pairs_sub_504 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_505 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_506 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_69420 : i.j.val < 8
          ·
            exact pairs_sub_507 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_69419 : j.j.val < 8
            ·
              by_cases h_69203 : i.i.val < 552
              ·
                by_cases h_68749 : 1663 - j.i.val < 888
                ·
                  by_cases h_68239 : i.j.val < 12
                  ·
                    exact pairs_sub_508 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_68238 : j.j.val < 4
                    ·
                      exact pairs_sub_509 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_510 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_511 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_512 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_513 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_75944 : 1663 - j.i.val < 880
        ·
          by_cases h_74366 : i.j.val < 8
          ·
            by_cases h_71582 : j.j.val < 8
            ·
              by_cases h_71248 : i.i.val < 568
              ·
                by_cases h_71224 : 1663 - j.i.val < 872
                ·
                  by_cases h_71222 : i.j.val < 4
                  ·
                    exact pairs_sub_514 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_71221 : j.j.val < 4
                    ·
                      exact pairs_sub_515 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_516 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_517 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_518 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_519 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_74365 : j.j.val < 8
            ·
              by_cases h_74203 : i.i.val < 568
              ·
                by_cases h_73667 : 1663 - j.i.val < 872
                ·
                  by_cases h_73297 : i.j.val < 12
                  ·
                    by_cases h_72617 : j.j.val < 4
                    ·
                      exact pairs_sub_520 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_521 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_522 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_523 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_524 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_525 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_75943 : i.j.val < 8
          ·
            by_cases h_75429 : j.j.val < 8
            ·
              exact pairs_sub_526 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_75428 : i.i.val < 568
              ·
                exact pairs_sub_527 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_528 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_529 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_530 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_95748 : j.j.val < 16
    ·
      by_cases h_95660 : i.i.val < 560
      ·
        by_cases h_82310 : 1663 - j.i.val < 880
        ·
          exact pairs_sub_531 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_82309 : i.j.val < 24
          ·
            by_cases h_82117 : j.j.val < 8
            ·
              by_cases h_81973 : i.i.val < 552
              ·
                by_cases h_78797 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_532 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_78796 : i.j.val < 20
                  ·
                    by_cases h_78588 : j.j.val < 4
                    ·
                      by_cases h_78074 : i.i.val < 548
                      ·
                        exact pairs_sub_533 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_534 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_535 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_536 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_81972 : 1663 - j.i.val < 888
                ·
                  by_cases h_80160 : i.j.val < 20
                  ·
                    by_cases h_80014 : j.j.val < 4
                    ·
                      exact pairs_sub_537 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_538 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_539 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_81971 : i.j.val < 20
                  ·
                    exact pairs_sub_540 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_81970 : j.j.val < 4
                    ·
                      exact pairs_sub_541 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_542 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_543 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_544 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_95659 : 1663 - j.i.val < 880
        ·
          by_cases h_85739 : i.j.val < 24
          ·
            by_cases h_85601 : j.j.val < 8
            ·
              by_cases h_85499 : i.i.val < 568
              ·
                by_cases h_83507 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_545 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_83506 : i.j.val < 20
                  ·
                    by_cases h_83402 : j.j.val < 4
                    ·
                      exact pairs_sub_546 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_547 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_548 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_85498 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_549 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_85497 : i.j.val < 20
                  ·
                    exact pairs_sub_550 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_551 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_552 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_553 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_95658 : i.j.val < 24
          ·
            by_cases h_94090 : j.j.val < 8
            ·
              by_cases h_93480 : i.i.val < 568
              ·
                by_cases h_89224 : 1663 - j.i.val < 888
                ·
                  by_cases h_87236 : i.j.val < 20
                  ·
                    exact pairs_sub_554 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_555 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_89223 : i.j.val < 20
                  ·
                    exact pairs_sub_556 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_89222 : j.j.val < 4
                    ·
                      by_cases h_88232 : i.i.val < 564
                      ·
                        exact pairs_sub_557 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_558 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_89221 : i.i.val < 564
                      ·
                        exact pairs_sub_559 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_560 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_93479 : 1663 - j.i.val < 888
                ·
                  by_cases h_91001 : i.j.val < 20
                  ·
                    exact pairs_sub_561 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_91000 : j.j.val < 4
                    ·
                      by_cases h_90172 : i.i.val < 572
                      ·
                        exact pairs_sub_562 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_563 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_564 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_93478 : i.j.val < 20
                  ·
                    exact pairs_sub_565 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_93477 : j.j.val < 4
                    ·
                      by_cases h_91949 : i.i.val < 572
                      ·
                        exact pairs_sub_566 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_567 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_93476 : i.i.val < 572
                      ·
                        exact pairs_sub_568 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_569 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_570 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_95657 : j.j.val < 8
            ·
              by_cases h_95575 : i.i.val < 568
              ·
                exact pairs_sub_571 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_95574 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_572 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_573 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_574 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_575 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_17_28 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 17 * 32 ≤ i.i.val) (hi1 : i.i.val < 18 * 32)
    (hmj0 : 28 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 29 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_140160 : i.j.val < 16
  ·
    by_cases h_105610 : j.j.val < 16
    ·
      by_cases h_105062 : i.i.val < 560
      ·
        by_cases h_97486 : 1663 - j.i.val < 912
        ·
          by_cases h_97484 : i.j.val < 8
          ·
            by_cases h_96872 : j.j.val < 8
            ·
              exact pairs_sub_576 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_96871 : i.i.val < 552
              ·
                exact pairs_sub_577 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_578 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_579 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_580 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_105061 : 1663 - j.i.val < 912
        ·
          by_cases h_105059 : i.j.val < 8
          ·
            by_cases h_98893 : j.j.val < 8
            ·
              exact pairs_sub_581 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_98892 : i.i.val < 568
              ·
                exact pairs_sub_582 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_583 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_105058 : j.j.val < 8
            ·
              by_cases h_100578 : i.i.val < 568
              ·
                exact pairs_sub_584 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_100577 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_585 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_586 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_105057 : i.i.val < 568
              ·
                by_cases h_101863 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_587 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_101862 : i.j.val < 12
                  ·
                    exact pairs_sub_588 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_589 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_105056 : 1663 - j.i.val < 904
                ·
                  by_cases h_102866 : i.j.val < 12
                  ·
                    exact pairs_sub_590 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_591 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_105055 : i.j.val < 12
                  ·
                    exact pairs_sub_592 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_105054 : j.j.val < 12
                    ·
                      by_cases h_104766 : i.i.val < 572
                      ·
                        exact pairs_sub_593 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_594 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_595 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_596 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_597 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_140159 : j.j.val < 16
    ·
      by_cases h_139999 : i.i.val < 560
      ·
        by_cases h_118763 : 1663 - j.i.val < 912
        ·
          by_cases h_118761 : i.j.val < 24
          ·
            by_cases h_116057 : j.j.val < 8
            ·
              by_cases h_114977 : i.i.val < 552
              ·
                by_cases h_110171 : 1663 - j.i.val < 904
                ·
                  by_cases h_107795 : i.j.val < 20
                  ·
                    exact pairs_sub_598 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_107794 : j.j.val < 4
                    ·
                      exact pairs_sub_599 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_600 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_110170 : i.j.val < 20
                  ·
                    exact pairs_sub_601 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_110169 : j.j.val < 4
                    ·
                      by_cases h_108891 : i.i.val < 548
                      ·
                        exact pairs_sub_602 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_603 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_110168 : i.i.val < 548
                      ·
                        exact pairs_sub_604 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_605 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_114976 : 1663 - j.i.val < 904
                ·
                  by_cases h_112356 : i.j.val < 20
                  ·
                    exact pairs_sub_606 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_112355 : j.j.val < 4
                    ·
                      by_cases h_111215 : i.i.val < 556
                      ·
                        exact pairs_sub_607 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_608 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_112354 : i.i.val < 556
                      ·
                        exact pairs_sub_609 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_610 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_114975 : i.j.val < 20
                  ·
                    exact pairs_sub_611 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_114974 : j.j.val < 4
                    ·
                      by_cases h_113382 : i.i.val < 556
                      ·
                        exact pairs_sub_612 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_613 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_114973 : i.i.val < 556
                      ·
                        exact pairs_sub_614 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_615 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_116056 : i.i.val < 552
              ·
                exact pairs_sub_616 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_617 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_118760 : j.j.val < 8
            ·
              by_cases h_118636 : i.i.val < 552
              ·
                exact pairs_sub_618 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_118635 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_619 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_118634 : i.j.val < 28
                  ·
                    by_cases h_118592 : j.j.val < 4
                    ·
                      exact pairs_sub_620 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_621 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_622 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_623 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_624 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_139998 : 1663 - j.i.val < 912
        ·
          by_cases h_139996 : i.j.val < 24
          ·
            by_cases h_135120 : j.j.val < 8
            ·
              by_cases h_131200 : i.i.val < 568
              ·
                by_cases h_125040 : 1663 - j.i.val < 904
                ·
                  by_cases h_121328 : i.j.val < 20
                  ·
                    exact pairs_sub_625 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_121327 : j.j.val < 4
                    ·
                      by_cases h_119753 : i.i.val < 564
                      ·
                        exact pairs_sub_626 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_627 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_121326 : i.i.val < 564
                      ·
                        exact pairs_sub_628 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_629 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_125039 : i.j.val < 20
                  ·
                    by_cases h_122457 : j.j.val < 4
                    ·
                      exact pairs_sub_630 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_631 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_125038 : j.j.val < 4
                    ·
                      exact pairs_sub_632 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_125037 : i.i.val < 564
                      ·
                        exact pairs_sub_633 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        by_cases h_125036 : 1663 - j.i.val < 908
                        ·
                          exact pairs_sub_634 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                        ·
                          exact pairs_sub_635 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_131199 : 1663 - j.i.val < 904
                ·
                  by_cases h_128627 : i.j.val < 20
                  ·
                    by_cases h_126161 : j.j.val < 4
                    ·
                      exact pairs_sub_636 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_637 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_128626 : j.j.val < 4
                    ·
                      exact pairs_sub_638 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_128625 : i.i.val < 572
                      ·
                        exact pairs_sub_639 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        by_cases h_128624 : 1663 - j.i.val < 900
                        ·
                          exact pairs_sub_640 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                        ·
                          exact pairs_sub_641 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_131198 : i.j.val < 20
                  ·
                    by_cases h_130090 : j.j.val < 4
                    ·
                      exact pairs_sub_642 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_130089 : i.i.val < 572
                      ·
                        exact pairs_sub_643 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_644 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_131197 : j.j.val < 4
                    ·
                      exact pairs_sub_645 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_131196 : i.i.val < 572
                      ·
                        exact pairs_sub_646 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_647 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_135119 : i.i.val < 568
              ·
                by_cases h_132847 : 1663 - j.i.val < 904
                ·
                  exact pairs_sub_648 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_132846 : i.j.val < 20
                  ·
                    exact pairs_sub_649 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_650 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_135118 : 1663 - j.i.val < 904
                ·
                  by_cases h_133768 : i.j.val < 20
                  ·
                    exact pairs_sub_651 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_652 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_135117 : i.j.val < 20
                  ·
                    by_cases h_134795 : j.j.val < 12
                    ·
                      by_cases h_134715 : i.i.val < 572
                      ·
                        exact pairs_sub_653 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_654 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_655 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_656 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_139995 : j.j.val < 8
            ·
              by_cases h_139461 : i.i.val < 568
              ·
                by_cases h_137775 : 1663 - j.i.val < 904
                ·
                  by_cases h_136223 : i.j.val < 28
                  ·
                    by_cases h_136191 : j.j.val < 4
                    ·
                      exact pairs_sub_657 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_658 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_659 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_137774 : i.j.val < 28
                  ·
                    by_cases h_137686 : j.j.val < 4
                    ·
                      exact pairs_sub_660 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_137685 : i.i.val < 564
                      ·
                        exact pairs_sub_661 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_662 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_663 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_139460 : 1663 - j.i.val < 904
                ·
                  by_cases h_138888 : i.j.val < 28
                  ·
                    by_cases h_138824 : j.j.val < 4
                    ·
                      exact pairs_sub_664 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_665 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_666 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_667 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_668 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_669 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_670 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_18_25 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 18 * 32 ≤ i.i.val) (hi1 : i.i.val < 19 * 32)
    (hmj0 : 25 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 26 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_144726 : i.j.val < 16
  ·
    by_cases h_144530 : j.j.val < 16
    ·
      by_cases h_144482 : i.i.val < 592
      ·
        exact pairs_sub_678 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_144481 : 1663 - j.i.val < 816
        ·
          exact pairs_sub_679 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_144480 : i.j.val < 8
          ·
            by_cases h_143664 : j.j.val < 8
            ·
              by_cases h_143568 : i.i.val < 600
              ·
                by_cases h_141704 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_680 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_141703 : i.j.val < 4
                  ·
                    exact pairs_sub_681 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_682 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_143567 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_683 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_143566 : i.j.val < 4
                  ·
                    exact pairs_sub_684 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_685 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_686 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_687 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_688 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_689 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_18_26 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 18 * 32 ≤ i.i.val) (hi1 : i.i.val < 19 * 32)
    (hmj0 : 26 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 27 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_165927 : i.j.val < 16
  ·
    by_cases h_158621 : j.j.val < 16
    ·
      by_cases h_158101 : i.i.val < 592
      ·
        by_cases h_153763 : 1663 - j.i.val < 848
        ·
          by_cases h_149919 : i.j.val < 8
          ·
            by_cases h_148707 : j.j.val < 8
            ·
              by_cases h_148591 : i.i.val < 584
              ·
                by_cases h_146163 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_690 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_146162 : i.j.val < 4
                  ·
                    exact pairs_sub_691 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_692 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_148590 : 1663 - j.i.val < 840
                ·
                  by_cases h_147236 : i.j.val < 4
                  ·
                    exact pairs_sub_693 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_694 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_148589 : i.j.val < 4
                  ·
                    exact pairs_sub_695 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_696 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_697 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_149918 : j.j.val < 8
            ·
              by_cases h_149882 : i.i.val < 584
              ·
                exact pairs_sub_698 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_149881 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_699 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_700 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_701 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_153762 : i.j.val < 8
          ·
            by_cases h_151770 : j.j.val < 8
            ·
              by_cases h_151478 : i.i.val < 584
              ·
                by_cases h_151454 : 1663 - j.i.val < 856
                ·
                  by_cases h_151432 : i.j.val < 4
                  ·
                    exact pairs_sub_702 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_703 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_704 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_705 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_706 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_153761 : j.j.val < 8
            ·
              by_cases h_153629 : i.i.val < 584
              ·
                by_cases h_153255 : 1663 - j.i.val < 856
                ·
                  by_cases h_152821 : i.j.val < 12
                  ·
                    exact pairs_sub_707 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_708 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_709 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_710 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_711 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_158100 : 1663 - j.i.val < 848
        ·
          by_cases h_156666 : i.j.val < 8
          ·
            by_cases h_155290 : j.j.val < 8
            ·
              by_cases h_155026 : i.i.val < 600
              ·
                by_cases h_155002 : 1663 - j.i.val < 840
                ·
                  by_cases h_154980 : i.j.val < 4
                  ·
                    exact pairs_sub_712 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_713 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_714 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_715 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_716 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_156665 : j.j.val < 8
            ·
              by_cases h_156551 : i.i.val < 600
              ·
                by_cases h_156267 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_717 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_718 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_719 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_720 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_158099 : i.j.val < 8
          ·
            by_cases h_157685 : j.j.val < 8
            ·
              exact pairs_sub_721 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_157684 : i.i.val < 600
              ·
                exact pairs_sub_722 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_723 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_724 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_725 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_165926 : j.j.val < 16
    ·
      by_cases h_165838 : i.i.val < 592
      ·
        by_cases h_160740 : 1663 - j.i.val < 848
        ·
          exact pairs_sub_726 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_160739 : i.j.val < 24
          ·
            by_cases h_160627 : j.j.val < 8
            ·
              by_cases h_160555 : i.i.val < 584
              ·
                exact pairs_sub_727 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_160554 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_728 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_729 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_730 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_731 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_165837 : 1663 - j.i.val < 848
        ·
          by_cases h_161977 : i.j.val < 24
          ·
            by_cases h_161895 : j.j.val < 8
            ·
              by_cases h_161835 : i.i.val < 600
              ·
                exact pairs_sub_732 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_733 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_734 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_735 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_165836 : i.j.val < 24
          ·
            by_cases h_165296 : j.j.val < 8
            ·
              by_cases h_165030 : i.i.val < 600
              ·
                by_cases h_163296 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_736 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_737 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_165029 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_738 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_165028 : i.j.val < 20
                  ·
                    exact pairs_sub_739 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_165027 : j.j.val < 4
                    ·
                      exact pairs_sub_740 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_741 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_742 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_743 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_744 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_18_27 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 18 * 32 ≤ i.i.val) (hi1 : i.i.val < 19 * 32)
    (hmj0 : 27 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 28 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_225698 : i.j.val < 16
  ·
    by_cases h_187218 : j.j.val < 16
    ·
      by_cases h_186094 : i.i.val < 592
      ·
        by_cases h_174796 : 1663 - j.i.val < 880
        ·
          by_cases h_167400 : i.j.val < 8
          ·
            by_cases h_166944 : j.j.val < 8
            ·
              exact pairs_sub_745 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_166943 : i.i.val < 584
              ·
                exact pairs_sub_746 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_747 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_748 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_174795 : i.j.val < 8
          ·
            by_cases h_168827 : j.j.val < 8
            ·
              exact pairs_sub_749 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_168826 : i.i.val < 584
              ·
                exact pairs_sub_750 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_751 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_174794 : j.j.val < 8
            ·
              by_cases h_170520 : i.i.val < 584
              ·
                exact pairs_sub_752 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_170519 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_753 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_754 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_174793 : i.i.val < 584
              ·
                by_cases h_171723 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_755 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_171722 : i.j.val < 12
                  ·
                    exact pairs_sub_756 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_757 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_174792 : 1663 - j.i.val < 888
                ·
                  by_cases h_172688 : i.j.val < 12
                  ·
                    exact pairs_sub_758 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_759 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_174791 : i.j.val < 12
                  ·
                    exact pairs_sub_760 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_174790 : j.j.val < 12
                    ·
                      by_cases h_174572 : i.i.val < 588
                      ·
                        exact pairs_sub_761 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_762 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_763 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_186093 : 1663 - j.i.val < 880
        ·
          by_cases h_182183 : i.j.val < 8
          ·
            by_cases h_176307 : j.j.val < 8
            ·
              exact pairs_sub_764 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_176306 : i.i.val < 600
              ·
                exact pairs_sub_765 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_766 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_182182 : j.j.val < 8
            ·
              by_cases h_178026 : i.i.val < 600
              ·
                exact pairs_sub_767 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_178025 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_768 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_769 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_182181 : i.i.val < 600
              ·
                by_cases h_179169 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_770 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_179168 : i.j.val < 12
                  ·
                    exact pairs_sub_771 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_772 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_182180 : 1663 - j.i.val < 872
                ·
                  by_cases h_180108 : i.j.val < 12
                  ·
                    exact pairs_sub_773 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_774 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_182179 : i.j.val < 12
                  ·
                    exact pairs_sub_775 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_182178 : j.j.val < 12
                    ·
                      by_cases h_182000 : i.i.val < 604
                      ·
                        exact pairs_sub_776 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_777 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_778 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_186092 : i.j.val < 8
          ·
            exact pairs_sub_779 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_186091 : j.j.val < 8
            ·
              by_cases h_183539 : i.i.val < 600
              ·
                by_cases h_183483 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_780 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_781 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_782 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_186090 : i.i.val < 600
              ·
                by_cases h_185860 : 1663 - j.i.val < 888
                ·
                  by_cases h_185648 : i.j.val < 12
                  ·
                    exact pairs_sub_783 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_185647 : j.j.val < 12
                    ·
                      by_cases h_185441 : i.i.val < 596
                      ·
                        exact pairs_sub_784 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_785 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_786 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_787 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_788 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_187217 : i.i.val < 592
      ·
        exact pairs_sub_789 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_790 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_225697 : j.j.val < 16
    ·
      by_cases h_225321 : i.i.val < 592
      ·
        by_cases h_209823 : 1663 - j.i.val < 880
        ·
          by_cases h_193941 : i.j.val < 24
          ·
            by_cases h_193087 : j.j.val < 8
            ·
              by_cases h_192719 : i.i.val < 584
              ·
                by_cases h_189599 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_791 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_189598 : i.j.val < 20
                  ·
                    exact pairs_sub_792 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_189597 : j.j.val < 4
                    ·
                      exact pairs_sub_793 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_794 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_192718 : 1663 - j.i.val < 872
                ·
                  by_cases h_190724 : i.j.val < 20
                  ·
                    exact pairs_sub_795 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_190723 : j.j.val < 4
                    ·
                      exact pairs_sub_796 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_797 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_192717 : i.j.val < 20
                  ·
                    exact pairs_sub_798 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_192716 : j.j.val < 4
                    ·
                      exact pairs_sub_799 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_192715 : i.i.val < 588
                      ·
                        exact pairs_sub_800 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_801 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_802 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_803 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_209822 : i.j.val < 24
          ·
            by_cases h_207060 : j.j.val < 8
            ·
              by_cases h_204576 : i.i.val < 584
              ·
                by_cases h_199578 : 1663 - j.i.val < 888
                ·
                  by_cases h_196232 : i.j.val < 20
                  ·
                    exact pairs_sub_804 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_196231 : j.j.val < 4
                    ·
                      exact pairs_sub_805 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_196230 : i.i.val < 580
                      ·
                        exact pairs_sub_806 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_807 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_199577 : i.j.val < 20
                  ·
                    by_cases h_197331 : j.j.val < 4
                    ·
                      exact pairs_sub_808 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_809 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_199576 : j.j.val < 4
                    ·
                      exact pairs_sub_810 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_199575 : i.i.val < 580
                      ·
                        exact pairs_sub_811 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_812 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_204575 : 1663 - j.i.val < 888
                ·
                  by_cases h_202569 : i.j.val < 20
                  ·
                    by_cases h_200645 : j.j.val < 4
                    ·
                      exact pairs_sub_813 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_814 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_202568 : j.j.val < 4
                    ·
                      exact pairs_sub_815 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_202567 : i.i.val < 588
                      ·
                        exact pairs_sub_816 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_817 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_204574 : i.j.val < 20
                  ·
                    by_cases h_203902 : j.j.val < 4
                    ·
                      exact pairs_sub_818 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_203901 : i.i.val < 588
                      ·
                        exact pairs_sub_819 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_820 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_821 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_207059 : i.i.val < 584
              ·
                by_cases h_205525 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_822 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_823 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_207058 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_824 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_207057 : i.j.val < 20
                  ·
                    exact pairs_sub_825 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_826 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_209821 : j.j.val < 8
            ·
              by_cases h_209479 : i.i.val < 584
              ·
                by_cases h_208495 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_827 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_828 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_209478 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_829 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_830 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_831 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_225320 : 1663 - j.i.val < 880
        ·
          by_cases h_221074 : i.j.val < 24
          ·
            by_cases h_219360 : j.j.val < 8
            ·
              by_cases h_217676 : i.i.val < 600
              ·
                by_cases h_214002 : 1663 - j.i.val < 872
                ·
                  by_cases h_211428 : i.j.val < 20
                  ·
                    exact pairs_sub_832 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_211427 : j.j.val < 4
                    ·
                      exact pairs_sub_833 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_211426 : i.i.val < 596
                      ·
                        exact pairs_sub_834 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_835 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_214001 : i.j.val < 20
                  ·
                    by_cases h_212463 : j.j.val < 4
                    ·
                      exact pairs_sub_836 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_837 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_214000 : j.j.val < 4
                    ·
                      exact pairs_sub_838 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_213999 : i.i.val < 596
                      ·
                        exact pairs_sub_839 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_840 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_217675 : 1663 - j.i.val < 872
                ·
                  by_cases h_216147 : i.j.val < 20
                  ·
                    by_cases h_214995 : j.j.val < 4
                    ·
                      exact pairs_sub_841 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_842 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_216146 : j.j.val < 4
                    ·
                      exact pairs_sub_843 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_844 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_217674 : i.j.val < 20
                  ·
                    by_cases h_217276 : j.j.val < 4
                    ·
                      exact pairs_sub_845 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_217275 : i.i.val < 604
                      ·
                        exact pairs_sub_846 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_847 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_848 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_219359 : i.i.val < 600
              ·
                exact pairs_sub_849 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_219358 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_850 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_851 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_221073 : j.j.val < 8
            ·
              by_cases h_220833 : i.i.val < 600
              ·
                exact pairs_sub_852 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_853 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_854 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_225319 : i.j.val < 24
          ·
            by_cases h_224461 : j.j.val < 8
            ·
              by_cases h_223219 : i.i.val < 600
              ·
                by_cases h_223019 : 1663 - j.i.val < 888
                ·
                  by_cases h_222815 : i.j.val < 20
                  ·
                    by_cases h_222301 : j.j.val < 4
                    ·
                      exact pairs_sub_855 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_222300 : i.i.val < 596
                      ·
                        exact pairs_sub_856 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_857 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_858 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_859 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_860 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_224460 : i.i.val < 600
              ·
                by_cases h_224230 : 1663 - j.i.val < 888
                ·
                  exact pairs_sub_861 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_862 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_863 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_864 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_865 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_18_28 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 18 * 32 ≤ i.i.val) (hi1 : i.i.val < 19 * 32)
    (hmj0 : 28 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 29 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_235815 : i.j.val < 16
  ·
    by_cases h_229801 : j.j.val < 16
    ·
      by_cases h_229627 : i.i.val < 592
      ·
        by_cases h_229581 : 1663 - j.i.val < 912
        ·
          by_cases h_229579 : i.j.val < 8
          ·
            exact pairs_sub_866 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_229578 : j.j.val < 8
            ·
              by_cases h_226998 : i.i.val < 584
              ·
                exact pairs_sub_867 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_868 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_229577 : i.i.val < 584
              ·
                by_cases h_229345 : 1663 - j.i.val < 904
                ·
                  by_cases h_229131 : i.j.val < 12
                  ·
                    exact pairs_sub_869 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_229130 : j.j.val < 12
                    ·
                      by_cases h_228892 : i.i.val < 580
                      ·
                        exact pairs_sub_870 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_871 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_872 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_873 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_874 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_875 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_876 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_877 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_235814 : j.j.val < 16
    ·
      by_cases h_235664 : i.i.val < 592
      ·
        by_cases h_235466 : 1663 - j.i.val < 912
        ·
          by_cases h_235464 : i.j.val < 24
          ·
            by_cases h_234280 : j.j.val < 8
            ·
              by_cases h_232576 : i.i.val < 584
              ·
                by_cases h_232328 : 1663 - j.i.val < 904
                ·
                  by_cases h_232072 : i.j.val < 20
                  ·
                    by_cases h_231194 : j.j.val < 4
                    ·
                      exact pairs_sub_878 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      by_cases h_231193 : i.i.val < 580
                      ·
                        exact pairs_sub_879 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_880 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_881 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_882 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_883 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_234279 : i.i.val < 584
              ·
                by_cases h_234007 : 1663 - j.i.val < 904
                ·
                  by_cases h_233733 : i.j.val < 20
                  ·
                    by_cases h_233491 : j.j.val < 12
                    ·
                      exact pairs_sub_884 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_885 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_886 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_887 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_888 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_235463 : j.j.val < 8
            ·
              exact pairs_sub_889 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_890 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_891 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_892 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_893 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_19_24 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 19 * 32 ≤ i.i.val) (hi1 : i.i.val < 20 * 32)
    (hmj0 : 24 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 25 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_238413 : i.j.val < 16
  ·
    by_cases h_238283 : j.j.val < 16
    ·
      by_cases h_238233 : i.i.val < 624
      ·
        exact pairs_sub_899 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_238232 : 1663 - j.i.val < 784
        ·
          exact pairs_sub_900 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_238231 : i.j.val < 8
          ·
            by_cases h_237829 : j.j.val < 8
            ·
              by_cases h_237751 : i.i.val < 632
              ·
                exact pairs_sub_901 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_237750 : 1663 - j.i.val < 792
                ·
                  exact pairs_sub_902 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_903 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_904 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_905 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_906 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_907 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_19_25 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 19 * 32 ≤ i.i.val) (hi1 : i.i.val < 20 * 32)
    (hmj0 : 25 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 26 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_250614 : i.j.val < 16
  ·
    by_cases h_247342 : j.j.val < 16
    ·
      by_cases h_246718 : i.i.val < 624
      ·
        by_cases h_243430 : 1663 - j.i.val < 816
        ·
          by_cases h_241186 : i.j.val < 8
          ·
            by_cases h_240612 : j.j.val < 8
            ·
              by_cases h_240526 : i.i.val < 616
              ·
                exact pairs_sub_908 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_240525 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_909 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_910 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_911 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_912 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_243429 : i.j.val < 8
          ·
            by_cases h_242413 : j.j.val < 8
            ·
              by_cases h_242151 : i.i.val < 616
              ·
                by_cases h_242127 : 1663 - j.i.val < 824
                ·
                  by_cases h_242105 : i.j.val < 4
                  ·
                    exact pairs_sub_913 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_914 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_915 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_916 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_917 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_243428 : j.j.val < 8
            ·
              by_cases h_243324 : i.i.val < 616
              ·
                exact pairs_sub_918 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_919 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_920 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_246717 : 1663 - j.i.val < 816
        ·
          by_cases h_245253 : i.j.val < 8
          ·
            by_cases h_244487 : j.j.val < 8
            ·
              exact pairs_sub_921 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_922 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_923 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_246716 : i.j.val < 8
          ·
            by_cases h_246338 : j.j.val < 8
            ·
              exact pairs_sub_924 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_246337 : i.i.val < 632
              ·
                exact pairs_sub_925 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_926 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_927 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_928 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_250613 : j.j.val < 16
    ·
      by_cases h_250521 : i.i.val < 624
      ·
        by_cases h_248271 : 1663 - j.i.val < 816
        ·
          exact pairs_sub_929 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_930 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_250520 : 1663 - j.i.val < 816
        ·
          exact pairs_sub_931 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_250519 : i.j.val < 24
          ·
            by_cases h_250259 : j.j.val < 8
            ·
              by_cases h_250101 : i.i.val < 632
              ·
                exact pairs_sub_932 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_933 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_934 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_935 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_936 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_19_26 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 19 * 32 ≤ i.i.val) (hi1 : i.i.val < 20 * 32)
    (hmj0 : 26 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 27 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_289755 : i.j.val < 16
  ·
    by_cases h_271789 : j.j.val < 16
    ·
      by_cases h_270395 : i.i.val < 624
      ·
        by_cases h_259317 : 1663 - j.i.val < 848
        ·
          by_cases h_252029 : i.j.val < 8
          ·
            by_cases h_251639 : j.j.val < 8
            ·
              exact pairs_sub_937 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_251638 : i.i.val < 616
              ·
                exact pairs_sub_938 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_939 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_940 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_259316 : i.j.val < 8
          ·
            by_cases h_253600 : j.j.val < 8
            ·
              exact pairs_sub_941 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_253599 : i.i.val < 616
              ·
                exact pairs_sub_942 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_943 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_259315 : j.j.val < 8
            ·
              by_cases h_255333 : i.i.val < 616
              ·
                exact pairs_sub_944 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_255332 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_945 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_946 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_259314 : i.i.val < 616
              ·
                by_cases h_256420 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_947 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_256419 : i.j.val < 12
                  ·
                    exact pairs_sub_948 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_949 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_259313 : 1663 - j.i.val < 856
                ·
                  by_cases h_257327 : i.j.val < 12
                  ·
                    exact pairs_sub_950 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_951 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_259312 : i.j.val < 12
                  ·
                    exact pairs_sub_952 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_259311 : j.j.val < 12
                    ·
                      by_cases h_259171 : i.i.val < 620
                      ·
                        exact pairs_sub_953 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_954 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_955 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_270394 : 1663 - j.i.val < 848
        ·
          by_cases h_266624 : i.j.val < 8
          ·
            by_cases h_260992 : j.j.val < 8
            ·
              exact pairs_sub_956 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_260991 : i.i.val < 632
              ·
                exact pairs_sub_957 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_958 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_266623 : j.j.val < 8
            ·
              by_cases h_262751 : i.i.val < 632
              ·
                exact pairs_sub_959 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_262750 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_960 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_961 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_266622 : i.i.val < 632
              ·
                by_cases h_263806 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_962 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_963 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_266621 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_964 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_266620 : i.j.val < 12
                  ·
                    exact pairs_sub_965 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_266619 : j.j.val < 12
                    ·
                      by_cases h_266499 : i.i.val < 636
                      ·
                        exact pairs_sub_966 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_967 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_968 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_270393 : i.j.val < 8
          ·
            exact pairs_sub_969 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_270392 : j.j.val < 8
            ·
              by_cases h_268008 : i.i.val < 632
              ·
                by_cases h_267954 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_970 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_971 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_972 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_270391 : i.i.val < 632
              ·
                by_cases h_270171 : 1663 - j.i.val < 856
                ·
                  by_cases h_269967 : i.j.val < 12
                  ·
                    exact pairs_sub_973 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_269966 : j.j.val < 12
                    ·
                      by_cases h_269840 : i.i.val < 628
                      ·
                        exact pairs_sub_974 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_975 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_976 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_977 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_978 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_271788 : i.i.val < 624
      ·
        exact pairs_sub_979 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_980 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_289754 : j.j.val < 16
    ·
      by_cases h_289402 : i.i.val < 624
      ·
        by_cases h_281652 : 1663 - j.i.val < 848
        ·
          by_cases h_274106 : i.j.val < 24
          ·
            by_cases h_273736 : j.j.val < 8
            ·
              by_cases h_273534 : i.i.val < 616
              ·
                exact pairs_sub_981 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_273533 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_982 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_983 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_984 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_985 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_281651 : i.j.val < 24
          ·
            by_cases h_280435 : j.j.val < 8
            ·
              by_cases h_279257 : i.i.val < 616
              ·
                by_cases h_276647 : 1663 - j.i.val < 856
                ·
                  exact pairs_sub_986 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_276646 : i.j.val < 20
                  ·
                    by_cases h_275822 : j.j.val < 4
                    ·
                      exact pairs_sub_987 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_988 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_989 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_279256 : 1663 - j.i.val < 856
                ·
                  by_cases h_278110 : i.j.val < 20
                  ·
                    exact pairs_sub_990 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_991 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_279255 : i.j.val < 20
                  ·
                    exact pairs_sub_992 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_993 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_280434 : i.i.val < 616
              ·
                exact pairs_sub_994 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_995 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_281650 : j.j.val < 8
            ·
              by_cases h_281470 : i.i.val < 616
              ·
                exact pairs_sub_996 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_997 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_998 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_289401 : 1663 - j.i.val < 848
        ·
          by_cases h_287017 : i.j.val < 24
          ·
            by_cases h_286177 : j.j.val < 8
            ·
              by_cases h_285317 : i.i.val < 632
              ·
                by_cases h_283431 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_999 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_283430 : i.j.val < 20
                  ·
                    exact pairs_sub_1000 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1001 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_285316 : 1663 - j.i.val < 840
                ·
                  by_cases h_284458 : i.j.val < 20
                  ·
                    exact pairs_sub_1002 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1003 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1004 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1005 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1006 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_289400 : i.j.val < 24
          ·
            by_cases h_288924 : j.j.val < 8
            ·
              by_cases h_288282 : i.i.val < 632
              ·
                by_cases h_288144 : 1663 - j.i.val < 856
                ·
                  by_cases h_288008 : i.j.val < 20
                  ·
                    exact pairs_sub_1007 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1008 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1009 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1010 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1011 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1012 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1013 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_19_27 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 19 * 32 ≤ i.i.val) (hi1 : i.i.val < 20 * 32)
    (hmj0 : 27 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 28 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_297630 : i.j.val < 16
  ·
    by_cases h_293908 : j.j.val < 16
    ·
      by_cases h_293684 : i.i.val < 624
      ·
        by_cases h_293638 : 1663 - j.i.val < 880
        ·
          by_cases h_293594 : i.j.val < 8
          ·
            exact pairs_sub_1014 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_293593 : j.j.val < 8
            ·
              by_cases h_291117 : i.i.val < 616
              ·
                by_cases h_291061 : 1663 - j.i.val < 872
                ·
                  exact pairs_sub_1015 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1016 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1017 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_293592 : i.i.val < 616
              ·
                by_cases h_293368 : 1663 - j.i.val < 872
                ·
                  by_cases h_293164 : i.j.val < 12
                  ·
                    exact pairs_sub_1018 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_293163 : j.j.val < 12
                    ·
                      by_cases h_292999 : i.i.val < 612
                      ·
                        exact pairs_sub_1019 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                      ·
                        exact pairs_sub_1020 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1021 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1022 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1023 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1024 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1025 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1026 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_297629 : j.j.val < 16
    ·
      by_cases h_297455 : i.i.val < 624
      ·
        by_cases h_297281 : 1663 - j.i.val < 880
        ·
          by_cases h_297097 : i.j.val < 24
          ·
            by_cases h_296443 : j.j.val < 8
            ·
              by_cases h_295561 : i.i.val < 616
              ·
                by_cases h_295391 : 1663 - j.i.val < 872
                ·
                  by_cases h_295225 : i.j.val < 20
                  ·
                    by_cases h_294927 : j.j.val < 4
                    ·
                      exact pairs_sub_1027 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1028 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1029 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1030 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1031 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1032 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1033 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1034 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1035 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1036 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_20_23 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 20 * 32 ≤ i.i.val) (hi1 : i.i.val < 21 * 32)
    (hmj0 : 23 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 24 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_299549 : i.j.val < 16
  ·
    by_cases h_299445 : j.j.val < 16
    ·
      by_cases h_299397 : i.i.val < 656
      ·
        exact pairs_sub_1041 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_299396 : 1663 - j.i.val < 752
        ·
          exact pairs_sub_1042 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_299395 : i.j.val < 8
          ·
            by_cases h_299143 : j.j.val < 8
            ·
              by_cases h_299065 : i.i.val < 664
              ·
                exact pairs_sub_1043 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1044 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1045 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1046 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1047 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_1048 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_20_24 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 20 * 32 ≤ i.i.val) (hi1 : i.i.val < 21 * 32)
    (hmj0 : 24 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 25 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_308644 : i.j.val < 16
  ·
    by_cases h_306796 : j.j.val < 16
    ·
      by_cases h_305946 : i.i.val < 656
      ·
        by_cases h_302840 : 1663 - j.i.val < 784
        ·
          by_cases h_301290 : i.j.val < 8
          ·
            by_cases h_300976 : j.j.val < 8
            ·
              by_cases h_300898 : i.i.val < 648
              ·
                exact pairs_sub_1049 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_300897 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1050 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1051 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1052 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1053 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_302839 : i.j.val < 8
          ·
            by_cases h_302217 : j.j.val < 8
            ·
              exact pairs_sub_1054 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1055 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1056 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_305945 : 1663 - j.i.val < 784
        ·
          by_cases h_304247 : i.j.val < 8
          ·
            exact pairs_sub_1057 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1058 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_305944 : i.j.val < 8
          ·
            by_cases h_305548 : j.j.val < 8
            ·
              exact pairs_sub_1059 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_305547 : i.i.val < 664
              ·
                exact pairs_sub_1060 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1061 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1062 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1063 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_308643 : j.j.val < 16
    ·
      by_cases h_308551 : i.i.val < 656
      ·
        exact pairs_sub_1064 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_308550 : 1663 - j.i.val < 784
        ·
          exact pairs_sub_1065 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1066 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1067 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_20_25 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 20 * 32 ≤ i.i.val) (hi1 : i.i.val < 21 * 32)
    (hmj0 : 25 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 26 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_340365 : i.j.val < 16
  ·
    by_cases h_330693 : j.j.val < 16
    ·
      by_cases h_328793 : i.i.val < 656
      ·
        by_cases h_317585 : 1663 - j.i.val < 816
        ·
          by_cases h_310189 : i.j.val < 8
          ·
            by_cases h_309809 : j.j.val < 8
            ·
              exact pairs_sub_1068 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_309808 : i.i.val < 648
              ·
                exact pairs_sub_1069 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1070 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1071 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_317584 : i.j.val < 8
          ·
            by_cases h_312022 : j.j.val < 8
            ·
              exact pairs_sub_1072 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_312021 : i.i.val < 648
              ·
                exact pairs_sub_1073 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1074 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_317583 : j.j.val < 8
            ·
              by_cases h_313775 : i.i.val < 648
              ·
                exact pairs_sub_1075 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_313774 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1076 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1077 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_317582 : i.i.val < 648
              ·
                by_cases h_314822 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1078 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1079 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_317581 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1080 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_317580 : i.j.val < 12
                  ·
                    by_cases h_316612 : j.j.val < 12
                    ·
                      exact pairs_sub_1081 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1082 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_317579 : j.j.val < 12
                    ·
                      exact pairs_sub_1083 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1084 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_328792 : 1663 - j.i.val < 816
        ·
          by_cases h_325070 : i.j.val < 8
          ·
            by_cases h_319568 : j.j.val < 8
            ·
              exact pairs_sub_1085 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_319567 : i.i.val < 664
              ·
                by_cases h_318679 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_1086 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1087 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1088 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_325069 : j.j.val < 8
            ·
              by_cases h_321317 : i.i.val < 664
              ·
                exact pairs_sub_1089 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_321316 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_1090 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1091 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_325068 : i.i.val < 664
              ·
                by_cases h_322360 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_1092 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1093 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_325067 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_1094 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_325066 : i.j.val < 12
                  ·
                    by_cases h_324192 : j.j.val < 12
                    ·
                      exact pairs_sub_1095 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1096 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1097 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_328791 : i.j.val < 8
          ·
            exact pairs_sub_1098 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_328790 : j.j.val < 8
            ·
              by_cases h_326536 : i.i.val < 664
              ·
                by_cases h_326484 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1099 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1100 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1101 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_328789 : i.i.val < 664
              ·
                by_cases h_328575 : 1663 - j.i.val < 824
                ·
                  by_cases h_328383 : i.j.val < 12
                  ·
                    by_cases h_327465 : j.j.val < 12
                    ·
                      exact pairs_sub_1102 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1103 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_328382 : j.j.val < 12
                    ·
                      exact pairs_sub_1104 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1105 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1106 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1107 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_330692 : i.i.val < 656
      ·
        by_cases h_329800 : 1663 - j.i.val < 816
        ·
          exact pairs_sub_1108 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1109 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1110 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_340364 : j.j.val < 16
    ·
      by_cases h_340018 : i.i.val < 656
      ·
        by_cases h_335760 : 1663 - j.i.val < 816
        ·
          by_cases h_331912 : i.j.val < 24
          ·
            by_cases h_331706 : j.j.val < 8
            ·
              exact pairs_sub_1111 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1112 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1113 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_335759 : i.j.val < 24
          ·
            by_cases h_335185 : j.j.val < 8
            ·
              by_cases h_334553 : i.i.val < 648
              ·
                by_cases h_333163 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1114 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1115 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_334552 : 1663 - j.i.val < 824
                ·
                  exact pairs_sub_1116 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1117 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1118 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1119 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_340017 : 1663 - j.i.val < 816
        ·
          by_cases h_338601 : i.j.val < 24
          ·
            by_cases h_338185 : j.j.val < 8
            ·
              by_cases h_337661 : i.i.val < 664
              ·
                exact pairs_sub_1120 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_337660 : 1663 - j.i.val < 808
                ·
                  exact pairs_sub_1121 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1122 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1123 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1124 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_340016 : i.j.val < 24
          ·
            by_cases h_339734 : j.j.val < 8
            ·
              exact pairs_sub_1125 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1126 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1127 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1128 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_20_26 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 20 * 32 ≤ i.i.val) (hi1 : i.i.val < 21 * 32)
    (hmj0 : 26 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 27 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_346786 : i.j.val < 16
  ·
    by_cases h_344498 : j.j.val < 16
    ·
      by_cases h_344224 : i.i.val < 656
      ·
        by_cases h_344178 : 1663 - j.i.val < 848
        ·
          by_cases h_344134 : i.j.val < 8
          ·
            exact pairs_sub_1129 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_344133 : j.j.val < 8
            ·
              by_cases h_341803 : i.i.val < 648
              ·
                by_cases h_341749 : 1663 - j.i.val < 840
                ·
                  exact pairs_sub_1130 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1131 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1132 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_344132 : i.i.val < 648
              ·
                by_cases h_343914 : 1663 - j.i.val < 840
                ·
                  by_cases h_343714 : i.j.val < 12
                  ·
                    exact pairs_sub_1133 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_343713 : j.j.val < 12
                    ·
                      exact pairs_sub_1134 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1135 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1136 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1137 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1138 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1139 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1140 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_346785 : j.j.val < 16
    ·
      by_cases h_346621 : i.i.val < 656
      ·
        by_cases h_346481 : 1663 - j.i.val < 848
        ·
          by_cases h_346347 : i.j.val < 24
          ·
            by_cases h_345977 : j.j.val < 8
            ·
              by_cases h_345467 : i.i.val < 648
              ·
                exact pairs_sub_1141 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1142 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1143 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1144 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1145 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1146 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1147 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_21_22 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 21 * 32 ≤ i.i.val) (hi1 : i.i.val < 22 * 32)
    (hmj0 : 22 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 23 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_347850 : i.j.val < 16
  ·
    exact pairs_sub_1151 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_1152 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_21_23 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 21 * 32 ≤ i.i.val) (hi1 : i.i.val < 22 * 32)
    (hmj0 : 23 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 24 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_361027 : i.j.val < 16
  ·
    by_cases h_357649 : j.j.val < 16
    ·
      by_cases h_356517 : i.i.val < 688
      ·
        by_cases h_350311 : 1663 - j.i.val < 752
        ·
          exact pairs_sub_1153 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_350310 : i.j.val < 8
          ·
            exact pairs_sub_1154 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_350309 : j.j.val < 8
            ·
              exact pairs_sub_1155 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1156 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_356516 : 1663 - j.i.val < 752
        ·
          by_cases h_351422 : i.j.val < 8
          ·
            exact pairs_sub_1157 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1158 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_356515 : i.j.val < 8
          ·
            by_cases h_353079 : j.j.val < 8
            ·
              exact pairs_sub_1159 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_353078 : i.i.val < 696
              ·
                exact pairs_sub_1160 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_353077 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1161 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1162 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_356514 : j.j.val < 8
            ·
              by_cases h_355760 : i.i.val < 696
              ·
                by_cases h_354130 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1163 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1164 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_355759 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1165 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_355758 : i.j.val < 12
                  ·
                    exact pairs_sub_1166 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_355757 : j.j.val < 4
                    ·
                      exact pairs_sub_1167 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1168 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1169 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_357648 : i.i.val < 688
      ·
        exact pairs_sub_1170 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_357647 : 1663 - j.i.val < 752
        ·
          exact pairs_sub_1171 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1172 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_361026 : j.j.val < 16
    ·
      by_cases h_360934 : i.i.val < 688
      ·
        exact pairs_sub_1173 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_360933 : 1663 - j.i.val < 752
        ·
          exact pairs_sub_1174 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_360932 : i.j.val < 24
          ·
            by_cases h_360798 : j.j.val < 8
            ·
              by_cases h_360598 : i.i.val < 696
              ·
                exact pairs_sub_1175 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_360597 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1176 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_360596 : i.j.val < 20
                  ·
                    exact pairs_sub_1177 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1178 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1179 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1180 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1181 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_21_24 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 21 * 32 ≤ i.i.val) (hi1 : i.i.val < 22 * 32)
    (hmj0 : 24 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 25 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_409290 : i.j.val < 16
  ·
    by_cases h_394640 : j.j.val < 16
    ·
      by_cases h_391844 : i.i.val < 688
      ·
        by_cases h_377182 : 1663 - j.i.val < 784
        ·
          by_cases h_366322 : i.j.val < 8
          ·
            by_cases h_362466 : j.j.val < 8
            ·
              exact pairs_sub_1182 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_362465 : i.i.val < 680
              ·
                exact pairs_sub_1183 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1184 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_366321 : j.j.val < 8
            ·
              by_cases h_365509 : i.i.val < 680
              ·
                by_cases h_363731 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1185 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1186 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_365508 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1187 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_365507 : i.j.val < 12
                  ·
                    exact pairs_sub_1188 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_365506 : j.j.val < 4
                    ·
                      exact pairs_sub_1189 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1190 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1191 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_377181 : i.j.val < 8
          ·
            by_cases h_368477 : j.j.val < 8
            ·
              exact pairs_sub_1192 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_368476 : i.i.val < 680
              ·
                by_cases h_367496 : 1663 - j.i.val < 792
                ·
                  exact pairs_sub_1193 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1194 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_368475 : 1663 - j.i.val < 792
                ·
                  exact pairs_sub_1195 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1196 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_377180 : j.j.val < 8
            ·
              by_cases h_372632 : i.i.val < 680
              ·
                by_cases h_370608 : 1663 - j.i.val < 792
                ·
                  by_cases h_369478 : i.j.val < 12
                  ·
                    exact pairs_sub_1197 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_369477 : j.j.val < 4
                    ·
                      exact pairs_sub_1198 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1199 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_370607 : i.j.val < 12
                  ·
                    exact pairs_sub_1200 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_370606 : j.j.val < 4
                    ·
                      exact pairs_sub_1201 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1202 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_372631 : 1663 - j.i.val < 792
                ·
                  by_cases h_371731 : i.j.val < 12
                  ·
                    exact pairs_sub_1203 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_371730 : j.j.val < 4
                    ·
                      exact pairs_sub_1204 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1205 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1206 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_377179 : i.i.val < 680
              ·
                by_cases h_374187 : 1663 - j.i.val < 792
                ·
                  exact pairs_sub_1207 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_374186 : i.j.val < 12
                  ·
                    exact pairs_sub_1208 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1209 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_377178 : 1663 - j.i.val < 792
                ·
                  by_cases h_375324 : i.j.val < 12
                  ·
                    exact pairs_sub_1210 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1211 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_377177 : i.j.val < 12
                  ·
                    by_cases h_376351 : j.j.val < 12
                    ·
                      exact pairs_sub_1212 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1213 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1214 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_391843 : 1663 - j.i.val < 784
        ·
          by_cases h_387997 : i.j.val < 8
          ·
            by_cases h_379617 : j.j.val < 8
            ·
              exact pairs_sub_1215 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_379616 : i.i.val < 696
              ·
                by_cases h_378490 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1216 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1217 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_379615 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1218 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1219 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_387996 : j.j.val < 8
            ·
              by_cases h_383574 : i.i.val < 696
              ·
                by_cases h_381672 : 1663 - j.i.val < 776
                ·
                  by_cases h_380570 : i.j.val < 12
                  ·
                    exact pairs_sub_1220 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_380569 : j.j.val < 4
                    ·
                      exact pairs_sub_1221 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1222 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_381671 : i.j.val < 12
                  ·
                    exact pairs_sub_1223 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_381670 : j.j.val < 4
                    ·
                      exact pairs_sub_1224 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1225 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_383573 : 1663 - j.i.val < 776
                ·
                  by_cases h_382751 : i.j.val < 12
                  ·
                    exact pairs_sub_1226 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    by_cases h_382750 : j.j.val < 4
                    ·
                      exact pairs_sub_1227 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1228 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1229 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_387995 : i.i.val < 696
              ·
                by_cases h_385073 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1230 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_385072 : i.j.val < 12
                  ·
                    exact pairs_sub_1231 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1232 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_387994 : 1663 - j.i.val < 776
                ·
                  by_cases h_386162 : i.j.val < 12
                  ·
                    exact pairs_sub_1233 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1234 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_387993 : i.j.val < 12
                  ·
                    by_cases h_387247 : j.j.val < 12
                    ·
                      exact pairs_sub_1235 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1236 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1237 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_391842 : i.j.val < 8
          ·
            exact pairs_sub_1238 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_391841 : j.j.val < 8
            ·
              by_cases h_389579 : i.i.val < 696
              ·
                by_cases h_389527 : 1663 - j.i.val < 792
                ·
                  exact pairs_sub_1239 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1240 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1241 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_391840 : i.i.val < 696
              ·
                by_cases h_391618 : 1663 - j.i.val < 792
                ·
                  by_cases h_391414 : i.j.val < 12
                  ·
                    by_cases h_390630 : j.j.val < 12
                    ·
                      exact pairs_sub_1242 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1243 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1244 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1245 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1246 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_394639 : i.i.val < 688
      ·
        by_cases h_393331 : 1663 - j.i.val < 784
        ·
          exact pairs_sub_1247 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1248 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_394638 : 1663 - j.i.val < 784
        ·
          by_cases h_394324 : i.j.val < 8
          ·
            exact pairs_sub_1249 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1250 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1251 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_409289 : j.j.val < 16
    ·
      by_cases h_408939 : i.i.val < 688
      ·
        by_cases h_403975 : 1663 - j.i.val < 784
        ·
          by_cases h_398375 : i.j.val < 24
          ·
            by_cases h_398225 : j.j.val < 8
            ·
              by_cases h_397973 : i.i.val < 680
              ·
                by_cases h_395811 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1252 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_395810 : i.j.val < 20
                  ·
                    exact pairs_sub_1253 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1254 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_397972 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1255 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_397971 : i.j.val < 20
                  ·
                    by_cases h_397821 : j.j.val < 4
                    ·
                      exact pairs_sub_1256 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1257 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1258 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1259 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1260 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_403974 : i.j.val < 24
          ·
            by_cases h_403662 : j.j.val < 8
            ·
              by_cases h_402880 : i.i.val < 680
              ·
                by_cases h_401364 : 1663 - j.i.val < 792
                ·
                  by_cases h_400026 : i.j.val < 20
                  ·
                    by_cases h_399854 : j.j.val < 4
                    ·
                      exact pairs_sub_1261 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1262 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1263 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_401363 : i.j.val < 20
                  ·
                    by_cases h_401197 : j.j.val < 4
                    ·
                      exact pairs_sub_1264 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1265 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1266 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_402879 : 1663 - j.i.val < 792
                ·
                  by_cases h_402499 : i.j.val < 20
                  ·
                    by_cases h_402351 : j.j.val < 4
                    ·
                      exact pairs_sub_1267 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1268 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1269 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1270 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1271 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1272 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_408938 : 1663 - j.i.val < 784
        ·
          by_cases h_408022 : i.j.val < 24
          ·
            by_cases h_407760 : j.j.val < 8
            ·
              by_cases h_407190 : i.i.val < 696
              ·
                by_cases h_406130 : 1663 - j.i.val < 776
                ·
                  by_cases h_405168 : i.j.val < 20
                  ·
                    by_cases h_405054 : j.j.val < 4
                    ·
                      exact pairs_sub_1273 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1274 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1275 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_406129 : i.j.val < 20
                  ·
                    exact pairs_sub_1276 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1277 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_407189 : 1663 - j.i.val < 776
                ·
                  exact pairs_sub_1278 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1279 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1280 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1281 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_408937 : i.j.val < 24
          ·
            exact pairs_sub_1282 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1283 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1284 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_21_25 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 21 * 32 ≤ i.i.val) (hi1 : i.i.val < 22 * 32)
    (hmj0 : 25 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 26 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_415211 : i.j.val < 16
  ·
    by_cases h_413607 : j.j.val < 16
    ·
      by_cases h_413241 : i.i.val < 688
      ·
        by_cases h_413191 : 1663 - j.i.val < 816
        ·
          by_cases h_413145 : i.j.val < 8
          ·
            exact pairs_sub_1285 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_413144 : j.j.val < 8
            ·
              by_cases h_410862 : i.i.val < 680
              ·
                by_cases h_410810 : 1663 - j.i.val < 808
                ·
                  by_cases h_410762 : i.j.val < 12
                  ·
                    exact pairs_sub_1286 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1287 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1288 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1289 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_413143 : i.i.val < 680
              ·
                by_cases h_412917 : 1663 - j.i.val < 808
                ·
                  by_cases h_412715 : i.j.val < 12
                  ·
                    by_cases h_411851 : j.j.val < 12
                    ·
                      exact pairs_sub_1290 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1291 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1292 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1293 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1294 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1295 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1296 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1297 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_415210 : j.j.val < 16
    ·
      by_cases h_415036 : i.i.val < 688
      ·
        by_cases h_414918 : 1663 - j.i.val < 816
        ·
          by_cases h_414802 : i.j.val < 24
          ·
            by_cases h_414568 : j.j.val < 8
            ·
              exact pairs_sub_1298 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1299 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1300 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1301 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1302 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1303 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_22_22 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 22 * 32 ≤ i.i.val) (hi1 : i.i.val < 23 * 32)
    (hmj0 : 22 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 23 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_421921 : i.j.val < 16
  ·
    by_cases h_420737 : j.j.val < 16
    ·
      by_cases h_419689 : i.i.val < 720
      ·
        by_cases h_416777 : 1663 - j.i.val < 720
        ·
          exact pairs_sub_1307 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_416776 : i.j.val < 8
          ·
            exact pairs_sub_1308 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1309 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_419688 : 1663 - j.i.val < 720
        ·
          exact pairs_sub_1310 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_419687 : i.j.val < 8
          ·
            by_cases h_418079 : j.j.val < 8
            ·
              exact pairs_sub_1311 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_418078 : i.i.val < 728
              ·
                exact pairs_sub_1312 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1313 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_419686 : j.j.val < 8
            ·
              by_cases h_419224 : i.i.val < 728
              ·
                exact pairs_sub_1314 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1315 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1316 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_420736 : i.i.val < 720
      ·
        exact pairs_sub_1317 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1318 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_421920 : j.j.val < 16
    ·
      by_cases h_421852 : i.i.val < 720
      ·
        exact pairs_sub_1319 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1320 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1321 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_22_23 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 22 * 32 ≤ i.i.val) (hi1 : i.i.val < 23 * 32)
    (hmj0 : 23 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 24 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_464082 : i.j.val < 16
  ·
    by_cases h_456546 : j.j.val < 16
    ·
      by_cases h_452234 : i.i.val < 720
      ·
        by_cases h_437616 : 1663 - j.i.val < 752
        ·
          by_cases h_426874 : i.j.val < 8
          ·
            by_cases h_423850 : j.j.val < 8
            ·
              exact pairs_sub_1322 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_423849 : i.i.val < 712
              ·
                exact pairs_sub_1323 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_423848 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1324 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1325 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_426873 : j.j.val < 8
            ·
              by_cases h_426137 : i.i.val < 712
              ·
                exact pairs_sub_1326 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_426136 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1327 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1328 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1329 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_437615 : i.j.val < 8
          ·
            by_cases h_429589 : j.j.val < 8
            ·
              exact pairs_sub_1330 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_429588 : i.i.val < 712
              ·
                by_cases h_428328 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1331 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1332 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_429587 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1333 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1334 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_437614 : j.j.val < 8
            ·
              by_cases h_433294 : i.i.val < 712
              ·
                by_cases h_431532 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1335 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_431531 : i.j.val < 12
                  ·
                    exact pairs_sub_1336 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1337 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_433293 : 1663 - j.i.val < 760
                ·
                  by_cases h_432531 : i.j.val < 12
                  ·
                    exact pairs_sub_1338 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1339 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1340 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_437613 : i.i.val < 712
              ·
                by_cases h_434729 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1341 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_434728 : i.j.val < 12
                  ·
                    exact pairs_sub_1342 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1343 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_437612 : 1663 - j.i.val < 760
                ·
                  by_cases h_435814 : i.j.val < 12
                  ·
                    exact pairs_sub_1344 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1345 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_437611 : i.j.val < 12
                  ·
                    by_cases h_436941 : j.j.val < 12
                    ·
                      exact pairs_sub_1346 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1347 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1348 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_452233 : 1663 - j.i.val < 752
        ·
          by_cases h_448459 : i.j.val < 8
          ·
            by_cases h_440815 : j.j.val < 8
            ·
              exact pairs_sub_1349 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_440814 : i.i.val < 728
              ·
                by_cases h_439360 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1350 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1351 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_440813 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1352 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1353 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_448458 : j.j.val < 8
            ·
              by_cases h_444118 : i.i.val < 728
              ·
                by_cases h_442564 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1354 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_442563 : i.j.val < 12
                  ·
                    exact pairs_sub_1355 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1356 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_444117 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1357 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1358 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_448457 : i.i.val < 728
              ·
                by_cases h_445565 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1359 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_445564 : i.j.val < 12
                  ·
                    exact pairs_sub_1360 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1361 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_448456 : 1663 - j.i.val < 744
                ·
                  by_cases h_446652 : i.j.val < 12
                  ·
                    exact pairs_sub_1362 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1363 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  by_cases h_448455 : i.j.val < 12
                  ·
                    by_cases h_447847 : j.j.val < 12
                    ·
                      exact pairs_sub_1364 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1365 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1366 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_452232 : i.j.val < 8
          ·
            exact pairs_sub_1367 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_452231 : j.j.val < 8
            ·
              exact pairs_sub_1368 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_452230 : i.i.val < 728
              ·
                by_cases h_452010 : 1663 - j.i.val < 760
                ·
                  by_cases h_451812 : i.j.val < 12
                  ·
                    by_cases h_451176 : j.j.val < 12
                    ·
                      exact pairs_sub_1369 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1370 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1371 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1372 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1373 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      by_cases h_456545 : i.i.val < 720
      ·
        by_cases h_454495 : 1663 - j.i.val < 752
        ·
          by_cases h_453223 : i.j.val < 8
          ·
            exact pairs_sub_1374 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1375 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_454494 : i.j.val < 8
          ·
            by_cases h_454126 : j.j.val < 24
            ·
              exact pairs_sub_1376 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1377 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1378 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_456544 : 1663 - j.i.val < 752
        ·
          by_cases h_456112 : i.j.val < 8
          ·
            by_cases h_455662 : j.j.val < 24
            ·
              by_cases h_455446 : i.i.val < 728
              ·
                exact pairs_sub_1379 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1380 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1381 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1382 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1383 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_464081 : j.j.val < 16
    ·
      by_cases h_463747 : i.i.val < 720
      ·
        by_cases h_461049 : 1663 - j.i.val < 752
        ·
          by_cases h_458259 : i.j.val < 24
          ·
            by_cases h_458131 : j.j.val < 8
            ·
              by_cases h_457965 : i.i.val < 712
              ·
                exact pairs_sub_1384 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                by_cases h_457964 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1385 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1386 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1387 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1388 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          by_cases h_461048 : i.j.val < 24
          ·
            by_cases h_460814 : j.j.val < 8
            ·
              by_cases h_460388 : i.i.val < 712
              ·
                by_cases h_459644 : 1663 - j.i.val < 760
                ·
                  exact pairs_sub_1389 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1390 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1391 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1392 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1393 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        by_cases h_463746 : 1663 - j.i.val < 752
        ·
          by_cases h_463120 : i.j.val < 24
          ·
            by_cases h_462892 : j.j.val < 8
            ·
              by_cases h_462524 : i.i.val < 728
              ·
                by_cases h_462000 : 1663 - j.i.val < 744
                ·
                  exact pairs_sub_1394 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1395 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1396 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              exact pairs_sub_1397 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            exact pairs_sub_1398 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1399 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1400 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_22_24 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 22 * 32 ≤ i.i.val) (hi1 : i.i.val < 23 * 32)
    (hmj0 : 24 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 25 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_469589 : i.j.val < 16
  ·
    by_cases h_468457 : j.j.val < 16
    ·
      by_cases h_467977 : i.i.val < 720
      ·
        by_cases h_467925 : 1663 - j.i.val < 784
        ·
          by_cases h_467875 : i.j.val < 8
          ·
            exact pairs_sub_1401 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_467874 : j.j.val < 8
            ·
              exact pairs_sub_1402 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_467873 : i.i.val < 712
              ·
                by_cases h_467653 : 1663 - j.i.val < 776
                ·
                  by_cases h_467465 : i.j.val < 12
                  ·
                    by_cases h_466765 : j.j.val < 12
                    ·
                      exact pairs_sub_1403 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                    ·
                      exact pairs_sub_1404 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1405 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1406 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1407 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1408 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1409 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1410 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    by_cases h_469588 : j.j.val < 16
    ·
      by_cases h_469410 : i.i.val < 720
      ·
        exact pairs_sub_1411 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1412 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1413 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_blk_23_23 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 23 * 32 ≤ i.i.val) (hi1 : i.i.val < 24 * 32)
    (hmj0 : 23 * 32 ≤ 1663 - j.i.val) (hmj1 : 1663 - j.i.val < 24 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h_473122 : i.j.val < 16
  ·
    by_cases h_472540 : j.j.val < 16
    ·
      by_cases h_472086 : i.i.val < 752
      ·
        by_cases h_472082 : 1663 - j.i.val < 752
        ·
          by_cases h_472032 : i.j.val < 8
          ·
            exact pairs_sub_1418 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
          ·
            by_cases h_472031 : j.j.val < 8
            ·
              exact pairs_sub_1419 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
            ·
              by_cases h_472030 : i.i.val < 744
              ·
                by_cases h_472004 : 1663 - j.i.val < 744
                ·
                  by_cases h_471808 : i.j.val < 12
                  ·
                    exact pairs_sub_1420 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                  ·
                    exact pairs_sub_1421 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
                ·
                  exact pairs_sub_1422 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
              ·
                exact pairs_sub_1423 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
        ·
          exact pairs_sub_1424 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
      ·
        exact pairs_sub_1425 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
    ·
      exact pairs_sub_1426 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass
  ·
    exact pairs_sub_1427 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) (by omega) (by omega) (by omega) (by have := i.j.isLt; omega) (by omega) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_0 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 0 * 32 ≤ i.i.val) (hi1 : i.i.val < 1 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h0 : 1663 - j.i.val < 1 * 32
  · exact pairs_sub_0 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h0 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h1 : 1663 - j.i.val < 2 * 32
  · exact pairs_sub_1 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h1 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h2 : 1663 - j.i.val < 3 * 32
  · exact pairs_sub_2 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h2 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h3 : 1663 - j.i.val < 4 * 32
  · exact pairs_sub_3 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h3 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h4 : 1663 - j.i.val < 5 * 32
  · exact pairs_sub_4 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h4 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_5 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_6 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_7 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_8 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_9 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_10 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_11 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_12 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_13 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_14 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_15 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_16 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_17 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_18 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_19 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_20 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_21 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_22 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_23 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_24 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_25 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_26 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_27 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_28 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_1 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 1 * 32 ≤ i.i.val) (hi1 : i.i.val < 2 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h1 : 1663 - j.i.val < 2 * 32
  · exact pairs_sub_29 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h1 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h2 : 1663 - j.i.val < 3 * 32
  · exact pairs_sub_30 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h2 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h3 : 1663 - j.i.val < 4 * 32
  · exact pairs_sub_31 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h3 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h4 : 1663 - j.i.val < 5 * 32
  · exact pairs_sub_32 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h4 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_33 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_34 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_35 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_36 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_37 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_38 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_39 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_40 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_41 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_42 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_43 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_44 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_45 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_46 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_47 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_48 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_49 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_50 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_51 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_52 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_53 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_54 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_55 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_56 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_2 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 2 * 32 ≤ i.i.val) (hi1 : i.i.val < 3 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h2 : 1663 - j.i.val < 3 * 32
  · exact pairs_sub_57 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h2 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h3 : 1663 - j.i.val < 4 * 32
  · exact pairs_sub_58 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h3 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h4 : 1663 - j.i.val < 5 * 32
  · exact pairs_sub_59 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h4 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_60 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_61 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_62 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_63 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_64 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_65 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_66 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_67 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_68 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_69 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_70 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_71 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_72 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_73 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_74 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_75 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_76 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_77 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_78 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_79 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_80 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_81 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_82 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_83 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_3 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 3 * 32 ≤ i.i.val) (hi1 : i.i.val < 4 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h3 : 1663 - j.i.val < 4 * 32
  · exact pairs_sub_84 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h3 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h4 : 1663 - j.i.val < 5 * 32
  · exact pairs_sub_85 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h4 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_86 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_87 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_88 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_89 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_90 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_91 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_92 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_93 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_94 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_95 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_96 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_97 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_98 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_99 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_100 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_101 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_102 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_103 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_104 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_105 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_106 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_107 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_108 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_109 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_4 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 4 * 32 ≤ i.i.val) (hi1 : i.i.val < 5 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h4 : 1663 - j.i.val < 5 * 32
  · exact pairs_sub_110 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h4 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_111 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_112 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_113 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_114 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_115 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_116 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_117 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_118 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_119 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_120 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_121 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_122 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_123 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_124 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_125 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_126 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_127 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_128 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_129 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_130 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_131 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_132 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_133 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_134 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_5 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 5 * 32 ≤ i.i.val) (hi1 : i.i.val < 6 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h5 : 1663 - j.i.val < 6 * 32
  · exact pairs_sub_135 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h5 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_136 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_137 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_138 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_139 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_140 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_141 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_142 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_143 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_144 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_145 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_146 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_147 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_148 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_149 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_150 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_151 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_152 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_153 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_154 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_155 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_156 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_157 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_158 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_6 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 6 * 32 ≤ i.i.val) (hi1 : i.i.val < 7 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h6 : 1663 - j.i.val < 7 * 32
  · exact pairs_sub_159 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h6 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_160 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_161 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_162 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_163 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_164 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_165 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_166 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_167 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_168 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_169 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_170 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_171 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_172 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_173 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_174 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_175 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_176 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_177 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_178 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_179 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_180 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_181 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_7 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 7 * 32 ≤ i.i.val) (hi1 : i.i.val < 8 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h7 : 1663 - j.i.val < 8 * 32
  · exact pairs_sub_182 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h7 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_183 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_184 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_185 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_186 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_187 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_188 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_189 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_190 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_191 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_192 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_193 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_194 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_195 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_196 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_197 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_198 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_199 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_200 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_201 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_202 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_203 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_8 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 8 * 32 ≤ i.i.val) (hi1 : i.i.val < 9 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h8 : 1663 - j.i.val < 9 * 32
  · exact pairs_sub_204 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h8 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_205 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_206 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_207 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_208 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_209 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_210 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_211 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_212 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_213 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_214 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_215 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_216 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_217 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_218 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_219 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_220 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_221 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_222 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_223 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_224 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_9 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 9 * 32 ≤ i.i.val) (hi1 : i.i.val < 10 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h9 : 1663 - j.i.val < 10 * 32
  · exact pairs_sub_225 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h9 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_226 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_227 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_228 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_229 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_230 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_231 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_232 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_233 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_234 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_235 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_236 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_237 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_238 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_239 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_240 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_241 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_242 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_243 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_244 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_10 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 10 * 32 ≤ i.i.val) (hi1 : i.i.val < 11 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h10 : 1663 - j.i.val < 11 * 32
  · exact pairs_sub_245 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h10 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_246 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_247 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_248 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_249 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_250 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_251 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_252 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_253 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_254 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_255 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_256 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_257 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_258 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_259 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_260 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_261 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_262 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_263 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_11 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 11 * 32 ≤ i.i.val) (hi1 : i.i.val < 12 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h11 : 1663 - j.i.val < 12 * 32
  · exact pairs_sub_264 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h11 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_265 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_266 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_267 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_268 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_269 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_270 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_271 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_272 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_273 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_274 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_275 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_276 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_277 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_278 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_279 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_280 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_281 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_12 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 12 * 32 ≤ i.i.val) (hi1 : i.i.val < 13 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h12 : 1663 - j.i.val < 13 * 32
  · exact pairs_sub_282 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h12 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_283 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_284 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_285 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_286 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_287 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_288 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_289 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_290 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_291 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_292 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_293 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_294 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_295 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_296 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_297 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_298 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_13 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 13 * 32 ≤ i.i.val) (hi1 : i.i.val < 14 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h13 : 1663 - j.i.val < 14 * 32
  · exact pairs_sub_299 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h13 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_300 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_301 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_302 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_303 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_304 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_305 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_306 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_307 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_308 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_309 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_310 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_311 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_312 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_313 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_314 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_14 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 14 * 32 ≤ i.i.val) (hi1 : i.i.val < 15 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h14 : 1663 - j.i.val < 15 * 32
  · exact pairs_sub_315 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h14 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_316 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_317 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_318 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_319 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_320 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_321 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_322 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_323 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_324 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_325 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_326 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_327 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_328 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_329 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_15 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 15 * 32 ≤ i.i.val) (hi1 : i.i.val < 16 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h15 : 1663 - j.i.val < 16 * 32
  · exact pairs_sub_330 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h15 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_331 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_332 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_333 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_334 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_335 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_336 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_337 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_338 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_339 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_340 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_341 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_342 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_blk_15_28 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) hpass

private theorem pairs_short_row_16 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 16 * 32 ≤ i.i.val) (hi1 : i.i.val < 17 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h16 : 1663 - j.i.val < 17 * 32
  · exact pairs_sub_354 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h16 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_355 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_356 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_357 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_358 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_359 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_360 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_361 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_362 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_363 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_364 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_blk_16_27 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 hpass
  exact pairs_blk_16_28 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) hpass

private theorem pairs_short_row_17 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 17 * 32 ≤ i.i.val) (hi1 : i.i.val < 18 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h17 : 1663 - j.i.val < 18 * 32
  · exact pairs_sub_462 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h17 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_463 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_464 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_465 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_466 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_467 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_468 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_469 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_470 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_blk_17_26 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_blk_17_27 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 hpass
  exact pairs_blk_17_28 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) hpass

private theorem pairs_short_row_18 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 18 * 32 ≤ i.i.val) (hi1 : i.i.val < 19 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h18 : 1663 - j.i.val < 19 * 32
  · exact pairs_sub_671 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h18 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_672 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_673 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_674 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_675 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_676 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_677 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_blk_18_25 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_blk_18_26 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_blk_18_27 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 hpass
  exact pairs_blk_18_28 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) hpass

private theorem pairs_short_row_19 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 19 * 32 ≤ i.i.val) (hi1 : i.i.val < 20 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h19 : 1663 - j.i.val < 20 * 32
  · exact pairs_sub_894 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h19 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_895 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_896 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_897 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_sub_898 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_blk_19_24 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_blk_19_25 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_blk_19_26 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_blk_19_27 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 hpass
  exact pairs_sub_1037 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_20 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 20 * 32 ≤ i.i.val) (hi1 : i.i.val < 21 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h20 : 1663 - j.i.val < 21 * 32
  · exact pairs_sub_1038 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h20 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_1039 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_sub_1040 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_blk_20_23 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_blk_20_24 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_blk_20_25 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_blk_20_26 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1148 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1149 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_21 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 21 * 32 ≤ i.i.val) (hi1 : i.i.val < 22 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h21 : 1663 - j.i.val < 22 * 32
  · exact pairs_sub_1150 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h21 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_blk_21_22 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_blk_21_23 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_blk_21_24 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_blk_21_25 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1304 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1305 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1306 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_22 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 22 * 32 ≤ i.i.val) (hi1 : i.i.val < 23 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h22 : 1663 - j.i.val < 23 * 32
  · exact pairs_blk_22_22 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h22 hpass
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_blk_22_23 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_blk_22_24 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_1414 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1415 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1416 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1417 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_23 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 23 * 32 ≤ i.i.val) (hi1 : i.i.val < 24 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h23 : 1663 - j.i.val < 24 * 32
  · exact pairs_blk_23_23 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h23 hpass
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_1428 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_1429 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1430 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1431 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1432 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_24 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 24 * 32 ≤ i.i.val) (hi1 : i.i.val < 25 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h24 : 1663 - j.i.val < 25 * 32
  · exact pairs_sub_1433 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h24 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_1434 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1435 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1436 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1437 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_25 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 25 * 32 ≤ i.i.val) (hi1 : i.i.val < 26 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h25 : 1663 - j.i.val < 26 * 32
  · exact pairs_sub_1438 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h25 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1439 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1440 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1441 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_26 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 26 * 32 ≤ i.i.val) (hi1 : i.i.val < 27 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h26 : 1663 - j.i.val < 27 * 32
  · exact pairs_sub_1442 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h26 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1443 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1444 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_27 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 27 * 32 ≤ i.i.val) (hi1 : i.i.val < 28 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h27 : 1663 - j.i.val < 28 * 32
  · exact pairs_sub_1445 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) h27 (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass
  exact pairs_sub_1446 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pairs_short_row_28 (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hi0 : 28 * 32 ≤ i.i.val) (hi1 : i.i.val < 29 * 32)
    (hpass : Passes D i j) : RetainedPair D i j := by
  exact pairs_sub_1447 i j hfol hsh hi912 hmj912 hsym hi0 hi1 (by omega) (by omega) (Nat.zero_le _) (by have := i.j.isLt; omega) (Nat.zero_le _) (by have := j.j.isLt; omega) hpass

private theorem pair_short_symm (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hpass : Passes D i j) : RetainedPair D i j := by
  by_cases h0 : i.i.val < 1 * 32
  · exact pairs_short_row_0 i j hfol hsh hi912 hmj912 hsym (by omega) h0 hpass
  by_cases h1 : i.i.val < 2 * 32
  · exact pairs_short_row_1 i j hfol hsh hi912 hmj912 hsym (by omega) h1 hpass
  by_cases h2 : i.i.val < 3 * 32
  · exact pairs_short_row_2 i j hfol hsh hi912 hmj912 hsym (by omega) h2 hpass
  by_cases h3 : i.i.val < 4 * 32
  · exact pairs_short_row_3 i j hfol hsh hi912 hmj912 hsym (by omega) h3 hpass
  by_cases h4 : i.i.val < 5 * 32
  · exact pairs_short_row_4 i j hfol hsh hi912 hmj912 hsym (by omega) h4 hpass
  by_cases h5 : i.i.val < 6 * 32
  · exact pairs_short_row_5 i j hfol hsh hi912 hmj912 hsym (by omega) h5 hpass
  by_cases h6 : i.i.val < 7 * 32
  · exact pairs_short_row_6 i j hfol hsh hi912 hmj912 hsym (by omega) h6 hpass
  by_cases h7 : i.i.val < 8 * 32
  · exact pairs_short_row_7 i j hfol hsh hi912 hmj912 hsym (by omega) h7 hpass
  by_cases h8 : i.i.val < 9 * 32
  · exact pairs_short_row_8 i j hfol hsh hi912 hmj912 hsym (by omega) h8 hpass
  by_cases h9 : i.i.val < 10 * 32
  · exact pairs_short_row_9 i j hfol hsh hi912 hmj912 hsym (by omega) h9 hpass
  by_cases h10 : i.i.val < 11 * 32
  · exact pairs_short_row_10 i j hfol hsh hi912 hmj912 hsym (by omega) h10 hpass
  by_cases h11 : i.i.val < 12 * 32
  · exact pairs_short_row_11 i j hfol hsh hi912 hmj912 hsym (by omega) h11 hpass
  by_cases h12 : i.i.val < 13 * 32
  · exact pairs_short_row_12 i j hfol hsh hi912 hmj912 hsym (by omega) h12 hpass
  by_cases h13 : i.i.val < 14 * 32
  · exact pairs_short_row_13 i j hfol hsh hi912 hmj912 hsym (by omega) h13 hpass
  by_cases h14 : i.i.val < 15 * 32
  · exact pairs_short_row_14 i j hfol hsh hi912 hmj912 hsym (by omega) h14 hpass
  by_cases h15 : i.i.val < 16 * 32
  · exact pairs_short_row_15 i j hfol hsh hi912 hmj912 hsym (by omega) h15 hpass
  by_cases h16 : i.i.val < 17 * 32
  · exact pairs_short_row_16 i j hfol hsh hi912 hmj912 hsym (by omega) h16 hpass
  by_cases h17 : i.i.val < 18 * 32
  · exact pairs_short_row_17 i j hfol hsh hi912 hmj912 hsym (by omega) h17 hpass
  by_cases h18 : i.i.val < 19 * 32
  · exact pairs_short_row_18 i j hfol hsh hi912 hmj912 hsym (by omega) h18 hpass
  by_cases h19 : i.i.val < 20 * 32
  · exact pairs_short_row_19 i j hfol hsh hi912 hmj912 hsym (by omega) h19 hpass
  by_cases h20 : i.i.val < 21 * 32
  · exact pairs_short_row_20 i j hfol hsh hi912 hmj912 hsym (by omega) h20 hpass
  by_cases h21 : i.i.val < 22 * 32
  · exact pairs_short_row_21 i j hfol hsh hi912 hmj912 hsym (by omega) h21 hpass
  by_cases h22 : i.i.val < 23 * 32
  · exact pairs_short_row_22 i j hfol hsh hi912 hmj912 hsym (by omega) h22 hpass
  by_cases h23 : i.i.val < 24 * 32
  · exact pairs_short_row_23 i j hfol hsh hi912 hmj912 hsym (by omega) h23 hpass
  by_cases h24 : i.i.val < 25 * 32
  · exact pairs_short_row_24 i j hfol hsh hi912 hmj912 hsym (by omega) h24 hpass
  by_cases h25 : i.i.val < 26 * 32
  · exact pairs_short_row_25 i j hfol hsh hi912 hmj912 hsym (by omega) h25 hpass
  by_cases h26 : i.i.val < 27 * 32
  · exact pairs_short_row_26 i j hfol hsh hi912 hmj912 hsym (by omega) h26 hpass
  by_cases h27 : i.i.val < 28 * 32
  · exact pairs_short_row_27 i j hfol hsh hi912 hmj912 hsym (by omega) h27 hpass
  exact pairs_short_row_28 i j hfol hsh hi912 hmj912 hsym (by omega) (by omega) hpass

private theorem pair_symm (i j : Cell) (hfol : i.follows j)
    (hi912 : i.i.val < 912) (hmj912 : 1663 - j.i.val < 912) (hsym : i.i.val ≤ 1663 - j.i.val)
    (hpass : Passes D i j) : RetainedPair D i j := by
  cases hsh : D.short i j
  · have hjlt := j.i.isLt
    exact False.elim (pair_long_valid i j hfol hi912 (by omega) (by omega) hsh hpass)
  · exact pair_short_symm i j hfol hsh hi912 hmj912 hsym hpass

theorem pair_valid : ∀ i j : Cell, i.follows j → i.left < 2.5 → -2.5 < j.right →
    Passes D i j → RetainedPair D i j := by
  intro i j hfol hi hj hpass
  have hi912 : i.i.val < 912 := by
    unfold Cell.left at hi
    have : (i.i.val : ℝ) < 912 := by linarith
    exact_mod_cast this
  have hmj912 : 1663 - j.i.val < 912 := by
    unfold Cell.right Cell.left at hj
    have : (751 : ℝ) < (j.i.val : ℝ) := by linarith
    have : 751 < j.i.val := by exact_mod_cast this
    omega
  by_cases hsym : i.i.val ≤ 1663 - j.i.val
  · exact pair_symm i j hfol hi912 hmj912 hsym hpass
  · have hfol' : (mirrorCell j).follows (mirrorCell i) := mirrorCell_follows hfol
    have hmj912' : 1663 - (mirrorCell i).i.val < 912 := by
      change 1663 - (1663 - i.i.val) < 912; omega
    have hsym' : (mirrorCell j).i.val ≤ 1663 - (mirrorCell i).i.val := by
      change 1663 - j.i.val ≤ 1663 - (1663 - i.i.val); omega
    exact retained_mirror (pair_symm (mirrorCell j) (mirrorCell i) hfol' hmj912 hmj912' hsym' (passes_mirror hpass))

end Witsenhausen.Anchor.Discharge.CenterTable
