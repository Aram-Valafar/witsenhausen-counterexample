import Discharge.CalEarly.P2Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z68B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z68D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14819716412042⟩,⟨false,14821795254164⟩⟩
private def halfA : Iv := ⟨⟨false,3799630220424⟩,⟨false,3799678086917⟩⟩
private def midB : Iv := ⟨⟨false,22632824809042⟩,⟨false,22635019578934⟩⟩
private def halfB : Iv := ⟨⟨false,4013478176570⟩,⟨false,4013546237859⟩⟩
private def midDiff : Iv := ⟨⟨true,7813224324772⟩,⟨true,7813108396996⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891479955221⟩,⟨true,3891418147101⟩⟩,
    ⟨⟨false,129430875598⟩,⟨false,129431303754⟩⟩, ⟨⟨false,824738027⟩,⟨false,824836048⟩⟩,
    ⟨⟨true,15654130⟩,⟨true,15653104⟩⟩, ⟨⟨true,777507⟩,⟨true,777438⟩⟩,
    ⟨⟨false,14883⟩,⟨false,14889⟩⟩, ⟨⟨false,819⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891419067291⟩,⟨false,3891479067491⟩⟩,
    ⟨⟨false,132024352982⟩,⟨false,132025347091⟩⟩, ⟨⟨false,1177426892⟩,⟨false,1177524710⟩⟩,
    ⟨⟨true,13616139⟩,⟨true,13616004⟩⟩, ⟨⟨true,1045607⟩,⟨true,1045509⟩⟩,
    ⟨⟨false,10912⟩,⟨false,10917⟩⟩, ⟨⟨false,1357⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1173615136246⟩,⟨false,1173949263595⟩⟩, [
        ⟨⟨false,1167312594668⟩,⟨false,1167650661865⟩⟩,
        ⟨⟨true,120794962566⟩,⟨true,120685815194⟩⟩,
        ⟨⟨false,12556604994⟩,⟨false,12576238282⟩⟩, ⟨⟨true,1317465477⟩,⟨true,1314485334⟩⟩,
        ⟨⟨false,138423974⟩,⟨false,138841376⟩⟩, ⟨⟨true,14715732⟩,⟨true,14659872⟩⟩,
        ⟨⟨false,1560957⟩,⟨false,1568242⟩⟩, ⟨⟨true,168004⟩,⟨true,167046⟩⟩,
        ⟨⟨false,17948⟩,⟨false,18099⟩⟩, ⟨⟨true,1977⟩,⟨true,1920⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1173615136246⟩,⟨false,1173949263595⟩⟩,
        ⟨⟨true,121454816867⟩,⟨true,121345614664⟩⟩,
        ⟨⟨false,12626088279⟩,⟨false,12645779474⟩⟩, ⟨⟨true,1324836339⟩,⟨true,1321844224⟩⟩,
        ⟨⟨false,139207566⟩,⟨false,139626898⟩⟩, ⟨⟨true,14799875⟩,⟨true,14743741⟩⟩,
        ⟨⟨false,1569975⟩,⟨false,1577302⟩⟩, ⟨⟨true,168983⟩,⟨true,168022⟩⟩,
        ⟨⟨false,18054⟩,⟨false,18207⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1979996053280⟩,⟨false,1980508434841⟩⟩, [
        ⟨⟨false,1971420825997⟩,⟨false,1971939392051⟩⟩,
        ⟨⟨true,180857173916⟩,⟨true,180683041194⟩⟩,
        ⟨⟨false,17088441484⟩,⟨false,17117237688⟩⟩, ⟨⟨true,1664833084⟩,⟨true,1660800309⟩⟩,
        ⟨⟨false,165178812⟩,⟨false,165706893⟩⟩, ⟨⟨true,16814781⟩,⟨true,16747799⟩⟩,
        ⟨⟨false,1725401⟩,⟨false,1733796⟩⟩, ⟨⟨true,181187⟩,⟨true,180093⟩⟩,
        ⟨⟨false,18971⟩,⟨false,19176⟩⟩, ⟨⟨true,2086⟩,⟨true,1980⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1979996053280⟩,⟨false,1980508434841⟩⟩,
        ⟨⟨true,181690714722⟩,⟨true,181516519132⟩⟩,
        ⟨⟨false,17171342761⟩,⟨false,17200212326⟩⟩, ⟨⟨true,1673253549⟩,⟨true,1669206363⟩⟩,
        ⟨⟨false,166044888⟩,⟨false,166575191⟩⟩, ⟨⟨true,16905507⟩,⟨true,16838219⟩⟩,
        ⟨⟨false,1734942⟩,⟨false,1743384⟩⟩, ⟨⟨true,182211⟩,⟨true,181110⟩⟩,
        ⟨⟨false,19082⟩,⟨false,19289⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2517795447909⟩,⟨false,2518392801450⟩⟩, [
        ⟨⟨false,2508640276105⟩,⟨false,2509244773437⟩⟩,
        ⟨⟨true,205414494613⟩,⟨true,205201704662⟩⟩,
        ⟨⟨false,18244837067⟩,⟨false,18277299498⟩⟩, ⟨⟨true,1721251418⟩,⟨true,1716941895⟩⟩,
        ⟨⟨false,167972875⟩,⟨false,168520134⟩⟩, ⟨⟨true,16958058⟩,⟨true,16889773⟩⟩,
        ⟨⟨false,1732726⟩,⟨false,1741239⟩⟩, ⟨⟨true,181601⟩,⟨true,180456⟩⟩,
        ⟨⟨false,18971⟩,⟨false,19224⟩⟩, ⟨⟨true,2118⟩,⟨true,1964⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2517795447909⟩,⟨false,2518392801450⟩⟩,
        ⟨⟨true,206276195806⟩,⟨true,206063337757⟩⟩,
        ⟨⟨false,18329139580⟩,⟨false,18361678390⟩⟩, ⟨⟨true,1729743393⟩,⟨true,1725419156⟩⟩,
        ⟨⟨false,168842632⟩,⟨false,169392139⟩⟩, ⟨⟨true,17048980⟩,⟨true,16980386⟩⟩,
        ⟨⟨false,1742276⟩,⟨false,1750837⟩⟩, ⟨⟨true,182625⟩,⟨true,181473⟩⟩,
        ⟨⟨false,19082⟩,⟨false,19337⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2865945019913⟩,⟨false,2866575633357⟩⟩, [
        ⟨⟨false,2856730039175⟩,⟨false,2857367973487⟩⟩,
        ⟨⟨true,211171378035⟩,⟨true,210935329985⟩⟩,
        ⟨⟨false,18363779220⟩,⟨false,18397205460⟩⟩, ⟨⟨true,1724018802⟩,⟨true,1719675021⟩⟩,
        ⟨⟨false,168039313⟩,⟨false,168587787⟩⟩, ⟨⟨true,16959792⟩,⟨true,16891430⟩⟩,
        ⟨⟨false,1732749⟩,⟨false,1741310⟩⟩, ⟨⟨true,181633⟩,⟨true,180440⟩⟩,
        ⟨⟨false,18955⟩,⟨false,19256⟩⟩, ⟨⟨true,2150⟩,⟨true,1948⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2865945019913⟩,⟨false,2866575633357⟩⟩,
        ⟨⟨true,212034456000⟩,⟨true,211798336968⟩⟩,
        ⟨⟨false,18448115138⟩,⟨false,18481618001⟩⟩, ⟨⟨true,1732511632⟩,⟨true,1728153126⟩⟩,
        ⟨⟨false,168909092⟩,⟨false,169459813⟩⟩, ⟨⟨true,17050716⟩,⟨true,16982043⟩⟩,
        ⟨⟨false,1742299⟩,⟨false,1750908⟩⟩, ⟨⟨true,182657⟩,⟨true,181457⟩⟩,
        ⟨⟨false,19066⟩,⟨false,19369⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3084702345481⟩,⟨false,3085354692763⟩⟩, [
        ⟨⟨false,3075461411810⟩,⟨false,3076121203081⟩⟩,
        ⟨⟨true,208366884751⟩,⟨true,208116508878⟩⟩,
        ⟨⟨false,18415354684⟩,⟨false,18449183210⟩⟩, ⟨⟨true,1722935356⟩,⟨true,1718578683⟩⟩,
        ⟨⟨false,168063758⟩,⟨false,168612682⟩⟩, ⟨⟨true,16959232⟩,⟨true,16890815⟩⟩,
        ⟨⟨false,1732744⟩,⟨false,1741353⟩⟩, ⟨⟨true,181649⟩,⟨true,180408⟩⟩,
        ⟨⟨false,18939⟩,⟨false,19288⟩⟩, ⟨⟨true,2166⟩,⟨true,1916⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3084702345481⟩,⟨false,3085354692763⟩⟩,
        ⟨⟨true,209229416042⟩,⟨true,208978972509⟩⟩,
        ⟨⟨false,18499702908⟩,⟨false,18533608120⟩⟩, ⟨⟨true,1731427896⟩,⟨true,1727056494⟩⟩,
        ⟨⟨false,168933544⟩,⟨false,169484716⟩⟩, ⟨⟨true,17050156⟩,⟨true,16981428⟩⟩,
        ⟨⟨false,1742294⟩,⟨false,1750951⟩⟩, ⟨⟨true,182673⟩,⟨true,181425⟩⟩,
        ⟨⟨false,19050⟩,⟨false,19401⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3218118368288⟩,⟨false,3218794855807⟩⟩, [
        ⟨⟨false,3208752588714⟩,⟨false,3209436836211⟩⟩,
        ⟨⟨true,202719814040⟩,⟨true,202460363626⟩⟩,
        ⟨⟨false,18664249981⟩,⟨false,18698770338⟩⟩, ⟨⟨true,1711560742⟩,⟨true,1707156347⟩⟩,
        ⟨⟨false,168600505⟩,⟨false,169152636⟩⟩, ⟨⟨true,16933211⟩,⟨true,16864554⟩⟩,
        ⟨⟨false,1734016⟩,⟨false,1742680⟩⟩, ⟨⟨true,181607⟩,⟨true,180318⟩⟩,
        ⟨⟨false,18923⟩,⟨false,19320⟩⟩, ⟨⟨true,2182⟩,⟨true,1884⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3218118368288⟩,⟨false,3218794855807⟩⟩,
        ⟨⟨true,203576638692⟩,⟨true,203317128901⟩⟩,
        ⟨⟨false,18748867614⟩,⟨false,18783464512⟩⟩, ⟨⟨true,1720040221⟩,⟨true,1715621064⟩⟩,
        ⟨⟨false,169470939⟩,⟨false,170025323⟩⟩, ⟨⟨true,17024101⟩,⟨true,16955134⟩⟩,
        ⟨⟨false,1743568⟩,⟨false,1752282⟩⟩, ⟨⟨true,182631⟩,⟨true,181335⟩⟩,
        ⟨⟨false,19034⟩,⟨false,19433⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3297098629284⟩,⟨false,3297795958914⟩⟩, [
        ⟨⟨false,3287524655648⟩,⟨false,3288230049608⟩⟩,
        ⟨⟨true,197041068459⟩,⟨true,196775754051⟩⟩,
        ⟨⟨false,19079373062⟩,⟨false,19114656736⟩⟩, ⟨⟨true,1680795444⟩,⟨true,1676312756⟩⟩,
        ⟨⟨false,170910641⟩,⟨false,171470708⟩⟩, ⟨⟨true,16757579⟩,⟨true,16688112⟩⟩,
        ⟨⟨false,1747510⟩,⟨false,1756285⟩⟩, ⟨⟨true,180579⟩,⟨true,179237⟩⟩,
        ⟨⟨false,18982⟩,⟨false,19427⟩⟩, ⟨⟨true,2197⟩,⟨true,1851⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3297098629284⟩,⟨false,3297795958914⟩⟩,
        ⟨⟨true,197882464410⟩,⟨true,197617099552⟩⟩,
        ⟨⟨false,19165149440⟩,⟨false,19200509658⟩⟩, ⟨⟨true,1689186804⟩,⟨true,1684689289⟩⟩,
        ⟨⟨false,171787849⟩,⟨false,172350189⟩⟩, ⟨⟨true,16847944⟩,⟨true,16778161⟩⟩,
        ⟨⟨false,1757105⟩,⟨false,1765927⟩⟩, ⟨⟨true,181602⟩,⟨true,180250⟩⟩,
        ⟨⟨false,19093⟩,⟨false,19540⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3342481741936⟩,⟨false,3343194874187⟩⟩, [
        ⟨⟨false,3332670407476⟩,⟨false,3333391821424⟩⟩,
        ⟨⟨true,192436716518⟩,⟨true,192167572872⟩⟩,
        ⟨⟨false,19552259846⟩,⟨false,19588223609⟩⟩, ⟨⟨true,1631884041⟩,⟨true,1627304101⟩⟩,
        ⟨⟨false,176004931⟩,⟨false,176577764⟩⟩, ⟨⟨true,16223420⟩,⟨true,16152247⟩⟩,
        ⟨⟨false,1803876⟩,⟨false,1812895⟩⟩, ⟨⟨true,174612⟩,⟨true,173198⟩⟩,
        ⟨⟨false,19598⟩,⟨false,20092⟩⟩, ⟨⟨true,2150⟩,⟨true,1756⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3342481741936⟩,⟨false,3343194874187⟩⟩,
        ⟨⟨true,193253562214⟩,⟨true,192984374620⟩⟩,
        ⟨⟨false,19640593314⟩,⟨false,19676634259⟩⟩, ⟨⟨true,1640007236⟩,⟨true,1635412285⟩⟩,
        ⟨⟨false,176910446⟩,⟨false,177485586⟩⟩, ⟨⟨true,16310779⟩,⟨true,16239283⟩⟩,
        ⟨⟨false,1813793⟩,⟨false,1822865⟩⟩, ⟨⟨true,175601⟩,⟨true,174178⟩⟩,
        ⟨⟨false,19711⟩,⟨false,20210⟩⟩, ⟨⟨true,2163⟩,⟨true,1765⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3156867825062⟩,⟨false,3158216348477⟩⟩, [
        ⟨⟨false,3139058328047⟩,⟨false,3140413042573⟩⟩,
        ⟨⟨true,333066965136⟩,⟨true,332710270484⟩⟩,
        ⟨⟨false,35478652351⟩,⟨false,35540987439⟩⟩, ⟨⟨true,3814937597⟩,⟨true,3805475712⟩⟩,
        ⟨⟨false,410474158⟩,⟨false,411812557⟩⟩, ⟨⟨true,44694143⟩,⟨true,44512502⟩⟩,
        ⟨⟨false,4851478⟩,⟨false,4875504⟩⟩, ⟨⟨true,534429⟩,⟨true,531284⟩⟩,
        ⟨⟨false,58427⟩,⟨false,58862⟩⟩, ⟨⟨true,6524⟩,⟨true,6439⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3156867825062⟩,⟨false,3158216348477⟩⟩,
        ⟨⟨true,334978018766⟩,⟨true,334620594923⟩⟩,
        ⟨⟨false,35684714211⟩,⟨false,35747286971⟩⟩, ⟨⟨true,3837327966⟩,⟨true,3827822104⟩⟩,
        ⟨⟨false,412909807⟩,⟨false,414255088⟩⟩, ⟨⟨true,44961878⟩,⟨true,44779244⟩⟩,
        ⟨⟨false,4880824⟩,⟨false,4904985⟩⟩, ⟨⟨true,537690⟩,⟨true,534523⟩⟩,
        ⟨⟨false,58785⟩,⟨false,59224⟩⟩, ⟨⟨true,6566⟩,⟨true,6478⟩⟩,
        ⟨⟨false,697⟩,⟨false,750⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4805445023768⟩,⟨false,4807380728259⟩⟩, [
        ⟨⟨false,4782705992017⟩,⟨false,4784651126259⟩⟩,
        ⟨⟨true,459591290481⟩,⟨true,459076745593⟩⟩,
        ⟨⟨false,45308173700⟩,⟨false,45392318986⟩⟩, ⟨⟨true,4590515130⟩,⟨true,4578527202⟩⟩,
        ⟨⟨false,471896128⟩,⟨false,473504541⟩⟩, ⟨⟨true,49648110⟩,⟨true,49438826⟩⟩,
        ⟨⟨false,5249983⟩,⟨false,5276791⟩⟩, ⟨⟨true,567202⟩,⟨true,563758⟩⟩,
        ⟨⟨false,61075⟩,⟨false,61578⟩⟩, ⟨⟨true,6772⟩,⟨true,6635⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4805445023768⟩,⟨false,4807380728259⟩⟩,
        ⟨⟨true,461890196489⟩,⟨true,461374768055⟩⟩,
        ⟨⟨false,45545040560⟩,⟨false,45629470510⟩⟩, ⟨⟨true,4615383017⟩,⟨true,4603344375⟩⟩,
        ⟨⟨false,474531662⟩,⟨false,476147756⟩⟩, ⟨⟨true,49932228⟩,⟨true,49721866⟩⟩,
        ⟨⟨false,5280668⟩,⟨false,5307621⟩⟩, ⟨⟨true,570580⟩,⟨true,567108⟩⟩,
        ⟨⟨false,61443⟩,⟨false,61948⟩⟩, ⟨⟨true,6815⟩,⟨true,6674⟩⟩,
        ⟨⟨false,693⟩,⟨false,795⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5638232632000⟩,⟨false,5640406444473⟩⟩, [
        ⟨⟨false,5614523126360⟩,⟨false,5616707530918⟩⟩,
        ⟨⟨true,499168271929⟩,⟨true,498584933982⟩⟩,
        ⟨⟨false,47243440148⟩,⟨false,47334107424⟩⟩, ⟨⟨true,4688396117⟩,⟨true,4675905142⟩⟩,
        ⟨⟨false,476909167⟩,⟨false,478553352⟩⟩, ⟨⟨true,49913620⟩,⟨true,49701867⟩⟩,
        ⟨⟨false,5263992⟩,⟨false,5290994⟩⟩, ⟨⟨true,567993⟩,⟨true,564495⟩⟩,
        ⟨⟨false,61095⟩,⟨false,61646⟩⟩, ⟨⟨true,6804⟩,⟨true,6619⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5638232632000⟩,⟨false,5640406444473⟩⟩,
        ⟨⟨true,501516041451⟩,⟨true,500931788357⟩⟩,
        ⟨⟨false,47482820926⟩,⟨false,47573779471⟩⟩, ⟨⟨true,4713396550⟩,⟨true,4700854236⟩⟩,
        ⟨⟨false,479551734⟩,⟨false,481203650⟩⟩, ⟨⟨true,50198123⟩,⟨true,49985290⟩⟩,
        ⟨⟨false,5294697⟩,⟨false,5321843⟩⟩, ⟨⟨true,571372⟩,⟨true,567846⟩⟩,
        ⟨⟨false,61463⟩,⟨false,62016⟩⟩, ⟨⟨true,6847⟩,⟨true,6658⟩⟩,
        ⟨⟨false,677⟩,⟨false,827⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6045173406336⟩,⟨false,6047435280047⟩⟩, [
        ⟨⟨false,6021384148426⟩,⟨false,6023656786459⟩⟩,
        ⟨⟨true,506455435559⟩,⟨true,505842184896⟩⟩,
        ⟨⟨false,47402098270⟩,⟨false,47494065452⟩⟩, ⟨⟨true,4692251863⟩,⟨true,4679712525⟩⟩,
        ⟨⟨false,477005414⟩,⟨false,478651365⟩⟩, ⟨⟨true,49916217⟩,⟨true,49704367⟩⟩,
        ⟨⟨false,5264039⟩,⟨false,5291090⟩⟩, ⟨⟨true,568025⟩,⟨true,564479⟩⟩,
        ⟨⟨false,61079⟩,⟨false,61678⟩⟩, ⟨⟨true,6836⟩,⟨true,6603⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6045173406336⟩,⟨false,6047435280047⟩⟩,
        ⟨⟨true,508805123834⟩,⟨true,508190952697⟩⟩,
        ⟨⟨false,47641527425⟩,⟨false,47733786267⟩⟩, ⟨⟨true,4717253583⟩,⟨true,4704662882⟩⟩,
        ⟨⟨false,479648014⟩,⟨false,481301697⟩⟩, ⟨⟨true,50200721⟩,⟨true,49987790⟩⟩,
        ⟨⟨false,5294744⟩,⟨false,5321939⟩⟩, ⟨⟨true,571404⟩,⟨true,567830⟩⟩,
        ⟨⟨false,61447⟩,⟨false,62048⟩⟩, ⟨⟨true,6879⟩,⟨true,6642⟩⟩,
        ⟨⟨false,661⟩,⟨false,859⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6237519671257⟩,⟨false,6239824376744⟩⟩, [
        ⟨⟨false,6213709336505⟩,⟨false,6216024912324⟩⟩,
        ⟨⟨true,504143023251⟩,⟨true,503516540274⟩⟩,
        ⟨⟨false,47443978919⟩,⟨false,47536270268⟩⟩, ⟨⟨true,4691377928⟩,⟨true,4678828475⟩⟩,
        ⟨⟨false,477025102⟩,⟨false,478671411⟩⟩, ⟨⟨true,49915771⟩,⟨true,49703868⟩⟩,
        ⟨⟨false,5264031⟩,⟨false,5291130⟩⟩, ⟨⟨true,568042⟩,⟨true,564448⟩⟩,
        ⟨⟨false,61063⟩,⟨false,61710⟩⟩, ⟨⟨true,6853⟩,⟨true,6572⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6237519671257⟩,⟨false,6239824376744⟩⟩,
        ⟨⟨true,506492270710⟩,⟨true,505864869787⟩⟩,
        ⟨⟨false,47683418008⟩,⟨false,47776001016⟩⟩, ⟨⟨true,4716379413⟩,⟨true,4703778596⟩⟩,
        ⟨⟨false,479667708⟩,⟨false,481321749⟩⟩, ⟨⟨true,50200275⟩,⟨true,49987291⟩⟩,
        ⟨⟨false,5294736⟩,⟨false,5321979⟩⟩, ⟨⟨true,571421⟩,⟨true,567799⟩⟩,
        ⟨⟨false,61431⟩,⟨false,62080⟩⟩, ⟨⟨true,6896⟩,⟨true,6611⟩⟩,
        ⟨⟨false,645⟩,⟨false,891⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6325459788892⟩,⟨false,6327793226247⟩⟩, [
        ⟨⟨false,6301567608765⟩,⟨false,6303912129567⟩⟩,
        ⟨⟨true,500433403784⟩,⟨true,499800880270⟩⟩,
        ⟨⟨false,47607132126⟩,⟨false,47699895538⟩⟩, ⟨⟨true,4683922098⟩,⟨true,4671342667⟩⟩,
        ⟨⟨false,477377638⟩,⟨false,479025957⟩⟩, ⟨⟨true,49898611⟩,⟨true,49686552⟩⟩,
        ⟨⟨false,5264865⟩,⟨false,5292019⟩⟩, ⟨⟨true,568023⟩,⟨true,564380⟩⟩,
        ⟨⟨false,61047⟩,⟨false,61742⟩⟩, ⟨⟨true,6869⟩,⟨true,6540⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6325459788892⟩,⟨false,6327793226247⟩⟩,
        ⟨⟨true,502778911431⟩,⟨true,502145474474⟩⟩,
        ⟨⟨false,47846748140⟩,⟨false,47939803120⟩⟩, ⟨⟨true,4708914967⟩,⟨true,4696284156⟩⟩,
        ⟨⟨false,480020673⟩,⟨false,481676726⟩⟩, ⟨⟨true,50183095⟩,⟨true,49969950⟩⟩,
        ⟨⟨false,5295571⟩,⟨false,5322868⟩⟩, ⟨⟨true,571401⟩,⟨true,567731⟩⟩,
        ⟨⟨false,61415⟩,⟨false,62112⟩⟩, ⟨⟨true,6912⟩,⟨true,6579⟩⟩,
        ⟨⟨false,629⟩,⟨false,923⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6364351922855⟩,⟨false,6366702187792⟩⟩, [
        ⟨⟨false,6340355523694⟩,⟨false,6342717019688⟩⟩,
        ⟨⟨true,497614195955⟩,⟨true,496978797850⟩⟩,
        ⟨⟨false,47814932928⟩,⟨false,47908085486⟩⟩, ⟨⟨true,4668387846⟩,⟨true,4655767641⟩⟩,
        ⟨⟨false,478554965⟩,⟨false,480207210⟩⟩, ⟨⟨true,49808225⟩,⟨true,49595752⟩⟩,
        ⟨⟨false,5271870⟩,⟨false,5299106⟩⟩, ⟨⟨true,567492⟩,⟨true,563799⟩⟩,
        ⟨⟨false,61066⟩,⟨false,61809⟩⟩, ⟨⟨true,6885⟩,⟨true,6508⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6364351922855⟩,⟨false,6366702187792⟩⟩,
        ⟨⟨true,499951912832⟩,⟨true,499315605526⟩⟩,
        ⟨⟨false,48055139406⟩,⟨false,48148583656⟩⟩, ⟨⟨true,4693335365⟩,⟨true,4680663750⟩⟩,
        ⟨⟨false,481201526⟩,⟨false,482861507⟩⟩, ⟨⟨true,50092432⟩,⟨true,49878868⟩⟩,
        ⟨⟨false,5302602⟩,⟨false,5329975⟩⟩, ⟨⟨true,570870⟩,⟨true,567147⟩⟩,
        ⟨⟨false,61434⟩,⟨false,62180⟩⟩, ⟨⟨true,6928⟩,⟨true,6547⟩⟩,
        ⟨⟨false,613⟩,⟨false,955⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6380990180517⟩,⟨false,6383349439109⟩⟩, [
        ⟨⟨false,6356904355441⟩,⟨false,6359274917516⟩⟩,
        ⟨⟨true,495903181672⟩,⟨true,495266200477⟩⟩,
        ⟨⟨false,47993088962⟩,⟨false,48086498569⟩⟩, ⟨⟨true,4649705350⟩,⟨true,4637047085⟩⟩,
        ⟨⟨false,480528155⟩,⟨false,482185513⟩⟩, ⟨⟨true,49598362⟩,⟨true,49385214⟩⟩,
        ⟨⟨false,5294324⟩,⟨false,5321687⟩⟩, ⟨⟨true,565091⟩,⟨true,561342⟩⟩,
        ⟨⟨false,61305⟩,⟨false,62096⟩⟩, ⟨⟨true,6881⟩,⟨true,6456⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6380990180517⟩,⟨false,6383349439109⟩⟩,
        ⟨⟨true,498231519940⟩,⟨true,497593632593⟩⟩,
        ⟨⟨false,48234285947⟩,⟨false,48327987620⟩⟩, ⟨⟨true,4674547508⟩,⟨true,4661837744⟩⟩,
        ⟨⟨false,483185998⟩,⟨false,484851108⟩⟩, ⟨⟨true,49881351⟩,⟨true,49667111⟩⟩,
        ⟨⟨false,5325188⟩,⟨false,5352687⟩⟩, ⟨⟨true,568455⟩,⟨true,564675⟩⟩,
        ⟨⟨false,61674⟩,⟨false,62473⟩⟩, ⟨⟨true,6924⟩,⟨true,6495⟩⟩,
        ⟨⟨false,597⟩,⟨false,987⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,338311270085⟩,⟨false,348883497275⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,338311270085⟩,⟨false,348883497275⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z68B0
