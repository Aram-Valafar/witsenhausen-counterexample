import Discharge.ShapeCert.Income.GP040P093Done
import Discharge.ShapeCert.Income.GP040P094Done
import Discharge.ShapeCert.Income.GP040P095
import Discharge.ShapeCert.Income.GP040P096
import Discharge.ShapeCert.Income.GP041P094
import Discharge.ShapeCert.Income.GP041P095Done
import Discharge.ShapeCert.Income.GP041P096Done
import Discharge.ShapeCert.Income.GP041P097
import Discharge.ShapeCert.Income.GP042P095
import Discharge.ShapeCert.Income.GP042P096Done
import Discharge.ShapeCert.Income.GP042P097Done
import Discharge.ShapeCert.Income.GP042P098
import Discharge.ShapeCert.Income.GP043P096
import Discharge.ShapeCert.Income.GP043P097Done
import Discharge.ShapeCert.Income.GP043P098Done
import Discharge.ShapeCert.Income.GP043P099
import Discharge.ShapeCert.Income.GP044P097
import Discharge.ShapeCert.Income.GP044P098Done
import Discharge.ShapeCert.Income.GP044P099Done
import Discharge.ShapeCert.Income.GP044P100
import Discharge.ShapeCert.Income.GP045P098
import Discharge.ShapeCert.Income.GP045P099Done
import Discharge.ShapeCert.Income.GP045P100Done
import Discharge.ShapeCert.Income.GP045P101
import Discharge.ShapeCert.Income.GP046P099
import Discharge.ShapeCert.Income.GP046P100Done
import Discharge.ShapeCert.Income.GP046P101Done
import Discharge.ShapeCert.Income.GP046P102
import Discharge.ShapeCert.Income.GP047P100
import Discharge.ShapeCert.Income.GP047P101Done
import Discharge.ShapeCert.Income.GP047P102Done
import Discharge.ShapeCert.Income.GP047P103
import Discharge.ShapeCert.Income.GP048P101
import Discharge.ShapeCert.Income.GP048P102Done
import Discharge.ShapeCert.Income.GP048P103Done
import Discharge.ShapeCert.Income.GP048P104
import Discharge.ShapeCert.Income.GP049P102
import Discharge.ShapeCert.Income.GP049P103Done
import Discharge.ShapeCert.Income.GP049P104Done
import Discharge.ShapeCert.Income.GP049P105
import Discharge.ShapeCert.Income.GP050P103
import Discharge.ShapeCert.Income.GP050P104Done
import Discharge.ShapeCert.Income.GP050P105Done
import Discharge.ShapeCert.Income.GP050P106
import Discharge.ShapeCert.Income.GP051P104
import Discharge.ShapeCert.Income.GP051P105Done
import Discharge.ShapeCert.Income.GP051P106Done
import Discharge.ShapeCert.Income.GP051P107
import Discharge.ShapeCert.Income.GP052P105
import Discharge.ShapeCert.Income.GP052P106Done
import Discharge.ShapeCert.Income.GP052P107Done
import Discharge.ShapeCert.Income.GP052P108
import Discharge.ShapeCert.Income.GP053P106
import Discharge.ShapeCert.Income.GP053P107Done
import Discharge.ShapeCert.Income.GP053P108Done
import Discharge.ShapeCert.Income.GP053P109
import Discharge.ShapeCert.Income.GP054P107
import Discharge.ShapeCert.Income.GP054P108Done
import Discharge.ShapeCert.Income.GP054P109Done
import Discharge.ShapeCert.Income.GP054P110
import Discharge.ShapeCert.Income.GP055P108
import Discharge.ShapeCert.Income.GP055P109Done
import Discharge.ShapeCert.Income.GP055P110Done
import Discharge.ShapeCert.Income.GP055P111
import Discharge.ShapeCert.Income.GP056P109
import Discharge.ShapeCert.Income.GP056P110Done
import Discharge.ShapeCert.Income.GP056P111Done
import Discharge.ShapeCert.Income.GP056P112
import Discharge.ShapeCert.Income.GP057P110
import Discharge.ShapeCert.Income.GP057P111Done
import Discharge.ShapeCert.Income.GP057P112Done
import Discharge.ShapeCert.Income.GP057P113
import Discharge.ShapeCert.Income.GP058P111
import Discharge.ShapeCert.Income.GP058P112Done
import Discharge.ShapeCert.Income.GP058P113Done
import Discharge.ShapeCert.Income.GP058P114
import Discharge.ShapeCert.Income.GP059P112
import Discharge.ShapeCert.Income.GP059P113Done
import Discharge.ShapeCert.Income.GP059P114Done
import Discharge.ShapeCert.Income.GP059P115
import Discharge.ShapeCert.Income.GP060P113
import Discharge.ShapeCert.Income.GP060P114Done
import Discharge.ShapeCert.Income.GP060P115Done
import Discharge.ShapeCert.Income.GP060P116
import Discharge.ShapeCert.Income.GP061P114
import Discharge.ShapeCert.Income.GP061P115Done
import Discharge.ShapeCert.Income.GP061P116Done
import Discharge.ShapeCert.Income.GP061P117
import Discharge.ShapeCert.Income.GP062P115
import Discharge.ShapeCert.Income.GP062P116Done
import Discharge.ShapeCert.Income.GP062P117Done
import Discharge.ShapeCert.Income.GP062P118
import Discharge.ShapeCert.Income.GP063P116
import Discharge.ShapeCert.Income.GP063P117Done
import Discharge.ShapeCert.Income.GP063P118Done
import Discharge.ShapeCert.Income.GP063P119
import Discharge.ShapeCert.Income.GP064P117
import Discharge.ShapeCert.Income.GP064P118Done
import Discharge.ShapeCert.Income.GP064P119Done
import Discharge.ShapeCert.Income.GP064P120
import Discharge.ShapeCert.Income.GP065P118
import Discharge.ShapeCert.Income.GP065P119Done
import Discharge.ShapeCert.Income.GP065P120Done
import Discharge.ShapeCert.Income.GP065P121
import Discharge.ShapeCert.Income.GP066P119
import Discharge.ShapeCert.Income.GP066P120Done
import Discharge.ShapeCert.Income.GP066P121Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F120

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip120P40 : RowDone Charts.extra .split₂ .second false 40 :=
    checkedRow 40 93 96 (by decide +kernel)
        (Segment.join 94
        (Segment.join 93
        (Segment.one GP040P093Done.paid120)
        (Segment.one GP040P094Done.paid120))
        (Segment.join 95
        (Segment.one GP040P095.paid120)
        (Segment.one GP040P096.paid120)))

private theorem strip120P41 : RowDone Charts.extra .split₂ .second false 41 :=
    checkedRow 41 94 97 (by decide +kernel)
        (Segment.join 95
        (Segment.join 94
        (Segment.one GP041P094.paid120)
        (Segment.one GP041P095Done.paid120))
        (Segment.join 96
        (Segment.one GP041P096Done.paid120)
        (Segment.one GP041P097.paid120)))

private theorem strip120P42 : RowDone Charts.extra .split₂ .second false 42 :=
    checkedRow 42 95 98 (by decide +kernel)
        (Segment.join 96
        (Segment.join 95
        (Segment.one GP042P095.paid120)
        (Segment.one GP042P096Done.paid120))
        (Segment.join 97
        (Segment.one GP042P097Done.paid120)
        (Segment.one GP042P098.paid120)))

private theorem strip120P43 : RowDone Charts.extra .split₂ .second false 43 :=
    checkedRow 43 96 99 (by decide +kernel)
        (Segment.join 97
        (Segment.join 96
        (Segment.one GP043P096.paid120)
        (Segment.one GP043P097Done.paid120))
        (Segment.join 98
        (Segment.one GP043P098Done.paid120)
        (Segment.one GP043P099.paid120)))

private theorem strip120P44 : RowDone Charts.extra .split₂ .second false 44 :=
    checkedRow 44 97 100 (by decide +kernel)
        (Segment.join 98
        (Segment.join 97
        (Segment.one GP044P097.paid120)
        (Segment.one GP044P098Done.paid120))
        (Segment.join 99
        (Segment.one GP044P099Done.paid120)
        (Segment.one GP044P100.paid120)))

private theorem strip120P45 : RowDone Charts.extra .split₂ .second false 45 :=
    checkedRow 45 98 101 (by decide +kernel)
        (Segment.join 99
        (Segment.join 98
        (Segment.one GP045P098.paid120)
        (Segment.one GP045P099Done.paid120))
        (Segment.join 100
        (Segment.one GP045P100Done.paid120)
        (Segment.one GP045P101.paid120)))

private theorem strip120P46 : RowDone Charts.extra .split₂ .second false 46 :=
    checkedRow 46 99 102 (by decide +kernel)
        (Segment.join 100
        (Segment.join 99
        (Segment.one GP046P099.paid120)
        (Segment.one GP046P100Done.paid120))
        (Segment.join 101
        (Segment.one GP046P101Done.paid120)
        (Segment.one GP046P102.paid120)))

private theorem strip120P47 : RowDone Charts.extra .split₂ .second false 47 :=
    checkedRow 47 100 103 (by decide +kernel)
        (Segment.join 101
        (Segment.join 100
        (Segment.one GP047P100.paid120)
        (Segment.one GP047P101Done.paid120))
        (Segment.join 102
        (Segment.one GP047P102Done.paid120)
        (Segment.one GP047P103.paid120)))

private theorem strip120P48 : RowDone Charts.extra .split₂ .second false 48 :=
    checkedRow 48 101 104 (by decide +kernel)
        (Segment.join 102
        (Segment.join 101
        (Segment.one GP048P101.paid120)
        (Segment.one GP048P102Done.paid120))
        (Segment.join 103
        (Segment.one GP048P103Done.paid120)
        (Segment.one GP048P104.paid120)))

private theorem strip120P49 : RowDone Charts.extra .split₂ .second false 49 :=
    checkedRow 49 102 105 (by decide +kernel)
        (Segment.join 103
        (Segment.join 102
        (Segment.one GP049P102.paid120)
        (Segment.one GP049P103Done.paid120))
        (Segment.join 104
        (Segment.one GP049P104Done.paid120)
        (Segment.one GP049P105.paid120)))

private theorem strip120P50 : RowDone Charts.extra .split₂ .second false 50 :=
    checkedRow 50 103 106 (by decide +kernel)
        (Segment.join 104
        (Segment.join 103
        (Segment.one GP050P103.paid120)
        (Segment.one GP050P104Done.paid120))
        (Segment.join 105
        (Segment.one GP050P105Done.paid120)
        (Segment.one GP050P106.paid120)))

private theorem strip120P51 : RowDone Charts.extra .split₂ .second false 51 :=
    checkedRow 51 104 107 (by decide +kernel)
        (Segment.join 105
        (Segment.join 104
        (Segment.one GP051P104.paid120)
        (Segment.one GP051P105Done.paid120))
        (Segment.join 106
        (Segment.one GP051P106Done.paid120)
        (Segment.one GP051P107.paid120)))

private theorem strip120P52 : RowDone Charts.extra .split₂ .second false 52 :=
    checkedRow 52 105 108 (by decide +kernel)
        (Segment.join 106
        (Segment.join 105
        (Segment.one GP052P105.paid120)
        (Segment.one GP052P106Done.paid120))
        (Segment.join 107
        (Segment.one GP052P107Done.paid120)
        (Segment.one GP052P108.paid120)))

private theorem strip120P53 : RowDone Charts.extra .split₂ .second false 53 :=
    checkedRow 53 106 109 (by decide +kernel)
        (Segment.join 107
        (Segment.join 106
        (Segment.one GP053P106.paid120)
        (Segment.one GP053P107Done.paid120))
        (Segment.join 108
        (Segment.one GP053P108Done.paid120)
        (Segment.one GP053P109.paid120)))

private theorem strip120P54 : RowDone Charts.extra .split₂ .second false 54 :=
    checkedRow 54 107 110 (by decide +kernel)
        (Segment.join 108
        (Segment.join 107
        (Segment.one GP054P107.paid120)
        (Segment.one GP054P108Done.paid120))
        (Segment.join 109
        (Segment.one GP054P109Done.paid120)
        (Segment.one GP054P110.paid120)))

private theorem strip120P55 : RowDone Charts.extra .split₂ .second false 55 :=
    checkedRow 55 108 111 (by decide +kernel)
        (Segment.join 109
        (Segment.join 108
        (Segment.one GP055P108.paid120)
        (Segment.one GP055P109Done.paid120))
        (Segment.join 110
        (Segment.one GP055P110Done.paid120)
        (Segment.one GP055P111.paid120)))

private theorem strip120P56 : RowDone Charts.extra .split₂ .second false 56 :=
    checkedRow 56 109 112 (by decide +kernel)
        (Segment.join 110
        (Segment.join 109
        (Segment.one GP056P109.paid120)
        (Segment.one GP056P110Done.paid120))
        (Segment.join 111
        (Segment.one GP056P111Done.paid120)
        (Segment.one GP056P112.paid120)))

private theorem strip120P57 : RowDone Charts.extra .split₂ .second false 57 :=
    checkedRow 57 110 113 (by decide +kernel)
        (Segment.join 111
        (Segment.join 110
        (Segment.one GP057P110.paid120)
        (Segment.one GP057P111Done.paid120))
        (Segment.join 112
        (Segment.one GP057P112Done.paid120)
        (Segment.one GP057P113.paid120)))

private theorem strip120P58 : RowDone Charts.extra .split₂ .second false 58 :=
    checkedRow 58 111 114 (by decide +kernel)
        (Segment.join 112
        (Segment.join 111
        (Segment.one GP058P111.paid120)
        (Segment.one GP058P112Done.paid120))
        (Segment.join 113
        (Segment.one GP058P113Done.paid120)
        (Segment.one GP058P114.paid120)))

private theorem strip120P59 : RowDone Charts.extra .split₂ .second false 59 :=
    checkedRow 59 112 115 (by decide +kernel)
        (Segment.join 113
        (Segment.join 112
        (Segment.one GP059P112.paid120)
        (Segment.one GP059P113Done.paid120))
        (Segment.join 114
        (Segment.one GP059P114Done.paid120)
        (Segment.one GP059P115.paid120)))

private theorem strip120P60 : RowDone Charts.extra .split₂ .second false 60 :=
    checkedRow 60 113 116 (by decide +kernel)
        (Segment.join 114
        (Segment.join 113
        (Segment.one GP060P113.paid120)
        (Segment.one GP060P114Done.paid120))
        (Segment.join 115
        (Segment.one GP060P115Done.paid120)
        (Segment.one GP060P116.paid120)))

private theorem strip120P61 : RowDone Charts.extra .split₂ .second false 61 :=
    checkedRow 61 114 117 (by decide +kernel)
        (Segment.join 115
        (Segment.join 114
        (Segment.one GP061P114.paid120)
        (Segment.one GP061P115Done.paid120))
        (Segment.join 116
        (Segment.one GP061P116Done.paid120)
        (Segment.one GP061P117.paid120)))

private theorem strip120P62 : RowDone Charts.extra .split₂ .second false 62 :=
    checkedRow 62 115 118 (by decide +kernel)
        (Segment.join 116
        (Segment.join 115
        (Segment.one GP062P115.paid120)
        (Segment.one GP062P116Done.paid120))
        (Segment.join 117
        (Segment.one GP062P117Done.paid120)
        (Segment.one GP062P118.paid120)))

private theorem strip120P63 : RowDone Charts.extra .split₂ .second false 63 :=
    checkedRow 63 116 119 (by decide +kernel)
        (Segment.join 117
        (Segment.join 116
        (Segment.one GP063P116.paid120)
        (Segment.one GP063P117Done.paid120))
        (Segment.join 118
        (Segment.one GP063P118Done.paid120)
        (Segment.one GP063P119.paid120)))

private theorem strip120P64 : RowDone Charts.extra .split₂ .second false 64 :=
    checkedRow 64 117 120 (by decide +kernel)
        (Segment.join 118
        (Segment.join 117
        (Segment.one GP064P117.paid120)
        (Segment.one GP064P118Done.paid120))
        (Segment.join 119
        (Segment.one GP064P119Done.paid120)
        (Segment.one GP064P120.paid120)))

private theorem strip120P65 : RowDone Charts.extra .split₂ .second false 65 :=
    checkedRow 65 118 121 (by decide +kernel)
        (Segment.join 119
        (Segment.join 118
        (Segment.one GP065P118.paid120)
        (Segment.one GP065P119Done.paid120))
        (Segment.join 120
        (Segment.one GP065P120Done.paid120)
        (Segment.one GP065P121.paid120)))

private theorem strip120P66 : RowDone Charts.extra .split₂ .second false 66 :=
    checkedRow 66 119 121 (by decide +kernel)
        (Segment.join 120
        (Segment.join 119
        (Segment.one GP066P119.paid120)
        (Segment.one GP066P120Done.paid120))
        (Segment.one GP066P121Done.paid120))

theorem frame120 : Complete Charts.extra .split₂ .second false :=
    checkedFrame 40 66 (by decide +kernel)
        (Segment.join 53
        (Segment.join 46
        (Segment.join 43
        (Segment.join 41
        (Segment.join 40
        (Segment.one strip120P40)
        (Segment.one strip120P41))
        (Segment.join 42
        (Segment.one strip120P42)
        (Segment.one strip120P43)))
        (Segment.join 45
        (Segment.join 44
        (Segment.one strip120P44)
        (Segment.one strip120P45))
        (Segment.one strip120P46)))
        (Segment.join 50
        (Segment.join 48
        (Segment.join 47
        (Segment.one strip120P47)
        (Segment.one strip120P48))
        (Segment.join 49
        (Segment.one strip120P49)
        (Segment.one strip120P50)))
        (Segment.join 52
        (Segment.join 51
        (Segment.one strip120P51)
        (Segment.one strip120P52))
        (Segment.one strip120P53))))
        (Segment.join 60
        (Segment.join 57
        (Segment.join 55
        (Segment.join 54
        (Segment.one strip120P54)
        (Segment.one strip120P55))
        (Segment.join 56
        (Segment.one strip120P56)
        (Segment.one strip120P57)))
        (Segment.join 59
        (Segment.join 58
        (Segment.one strip120P58)
        (Segment.one strip120P59))
        (Segment.one strip120P60)))
        (Segment.join 63
        (Segment.join 62
        (Segment.join 61
        (Segment.one strip120P61)
        (Segment.one strip120P62))
        (Segment.one strip120P63))
        (Segment.join 65
        (Segment.join 64
        (Segment.one strip120P64)
        (Segment.one strip120P65))
        (Segment.one strip120P66)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F120
