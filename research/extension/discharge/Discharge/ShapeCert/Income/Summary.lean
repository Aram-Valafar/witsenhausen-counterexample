import Discharge.ShapeCert.Income.F010
import Discharge.ShapeCert.Income.F020
import Discharge.ShapeCert.Income.F030
import Discharge.ShapeCert.Income.F031
import Discharge.ShapeCert.Income.F041
import Discharge.ShapeCert.Income.F110
import Discharge.ShapeCert.Income.F120
import Discharge.ShapeCert.Income.F130
import Discharge.ShapeCert.Income.F131
import Discharge.ShapeCert.Income.F141
import Discharge.ShapeCert.Income.F200
import Discharge.ShapeCert.Income.F210
import Discharge.ShapeCert.Income.F220
import Discharge.ShapeCert.Income.F230
import Discharge.ShapeCert.Income.F231
import Discharge.ShapeCert.Income.F241
import Discharge.ShapeCert.Income.F300
import Discharge.ShapeCert.Income.F310
import Discharge.ShapeCert.Income.F320
import Discharge.ShapeCert.Income.F330
import Discharge.ShapeCert.Income.F331
import Discharge.ShapeCert.Income.F341
import Discharge.ShapeCert.Income.F400
import Discharge.ShapeCert.Income.F410
import Discharge.ShapeCert.Income.F420
import Discharge.ShapeCert.Income.F430
import Discharge.ShapeCert.Income.F441
import Discharge.ShapeCert.Income.F500
import Discharge.ShapeCert.Income.F510
import Discharge.ShapeCert.Income.F520
import Discharge.ShapeCert.Income.F530
import Discharge.ShapeCert.Income.F541

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.Summary

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem frame000 : Complete Charts.extra .split₁ .central false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame001 : Complete Charts.extra .split₁ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame011 : Complete Charts.extra .split₁ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame021 : Complete Charts.extra .split₁ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame040 : Complete Charts.extra .split₁ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame100 : Complete Charts.extra .split₂ .central false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame101 : Complete Charts.extra .split₂ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame111 : Complete Charts.extra .split₂ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame121 : Complete Charts.extra .split₂ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame140 : Complete Charts.extra .split₂ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame201 : Complete Charts.extra .double₁ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame211 : Complete Charts.extra .double₁ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame221 : Complete Charts.extra .double₁ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame240 : Complete Charts.extra .double₁ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame301 : Complete Charts.extra .double₂ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame311 : Complete Charts.extra .double₂ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame321 : Complete Charts.extra .double₂ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame340 : Complete Charts.extra .double₂ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame401 : Complete Charts.extra .late₁ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame411 : Complete Charts.extra .late₁ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame421 : Complete Charts.extra .late₁ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame431 : Complete Charts.extra .late₁ .third true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame440 : Complete Charts.extra .late₁ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame501 : Complete Charts.extra .late₂ .central true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame511 : Complete Charts.extra .late₂ .first true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame521 : Complete Charts.extra .late₂ .second true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame531 : Complete Charts.extra .late₂ .third true :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem frame540 : Complete Charts.extra .late₂ .fourth false :=
    checkedFrame 1 0 (by decide +kernel)
        (Segment.empty (by decide))

theorem all_income (g : Pass) (k : Layer) (last : Bool) (i j : ℤ)
        (h : Regions.Contains g k last i j) :
        Earns Charts.extra g k last i j := by
    revert i j
    cases g <;> cases k <;> cases last
    · exact Summary.frame000
    · exact Summary.frame001
    · exact F010.frame010
    · exact Summary.frame011
    · exact F020.frame020
    · exact Summary.frame021
    · exact F030.frame030
    · exact F031.frame031
    · exact Summary.frame040
    · exact F041.frame041
    · exact Summary.frame100
    · exact Summary.frame101
    · exact F110.frame110
    · exact Summary.frame111
    · exact F120.frame120
    · exact Summary.frame121
    · exact F130.frame130
    · exact F131.frame131
    · exact Summary.frame140
    · exact F141.frame141
    · exact F200.frame200
    · exact Summary.frame201
    · exact F210.frame210
    · exact Summary.frame211
    · exact F220.frame220
    · exact Summary.frame221
    · exact F230.frame230
    · exact F231.frame231
    · exact Summary.frame240
    · exact F241.frame241
    · exact F300.frame300
    · exact Summary.frame301
    · exact F310.frame310
    · exact Summary.frame311
    · exact F320.frame320
    · exact Summary.frame321
    · exact F330.frame330
    · exact F331.frame331
    · exact Summary.frame340
    · exact F341.frame341
    · exact F400.frame400
    · exact Summary.frame401
    · exact F410.frame410
    · exact Summary.frame411
    · exact F420.frame420
    · exact Summary.frame421
    · exact F430.frame430
    · exact Summary.frame431
    · exact Summary.frame440
    · exact F441.frame441
    · exact F500.frame500
    · exact Summary.frame501
    · exact F510.frame510
    · exact Summary.frame511
    · exact F520.frame520
    · exact Summary.frame521
    · exact F530.frame530
    · exact Summary.frame531
    · exact Summary.frame540
    · exact F541.frame541

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.Summary
