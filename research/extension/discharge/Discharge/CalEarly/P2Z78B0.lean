import Discharge.CalEarly.P2Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z78B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z78D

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

private def midA : Iv := ⟨⟨false,14861298159184⟩,⟨false,14863377518743⟩⟩
private def halfA : Iv := ⟨⟨false,3800588709784⟩,⟨false,3800636699243⟩⟩
private def midB : Iv := ⟨⟨false,22676727171761⟩,⟨false,22678922678549⟩⟩
private def halfB : Iv := ⟨⟨false,4014840302790⟩,⟨false,4014908460566⟩⟩
private def midDiff : Iv := ⟨⟨true,7815545159806⟩,⟨true,7815429012575⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892681888785⟩,⟨true,3892618885752⟩⟩,
    ⟨⟨false,129439464734⟩,⟨false,129439895713⟩⟩, ⟨⟨false,826694400⟩,⟨false,826792470⟩⟩,
    ⟨⟨true,15634091⟩,⟨true,15633061⟩⟩, ⟨⟨true,778773⟩,⟨true,778704⟩⟩,
    ⟨⟨false,14850⟩,⟨false,14855⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892620351138⟩,⟨false,3892680455854⟩⟩,
    ⟨⟨false,132044263986⟩,⟨false,132045261179⟩⟩, ⟨⟨false,1179383521⟩,⟨false,1179481386⟩⟩,
    ⟨⟨true,13613914⟩,⟨true,13613775⟩⟩, ⟨⟨true,1047482⟩,⟨true,1047383⟩⟩,
    ⟨⟨false,10897⟩,⟨false,10901⟩⟩, ⟨⟨false,1362⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1179420762488⟩,⟨false,1179757202290⟩⟩, [
        ⟨⟨false,1173085876694⟩,⟨false,1173426401744⟩⟩,
        ⟨⟨true,121403790586⟩,⟨true,121292709845⟩⟩,
        ⟨⟨false,12620775086⟩,⟨false,12640786858⟩⟩, ⟨⟨true,1324347265⟩,⟨true,1321308639⟩⟩,
        ⟨⟨false,139153434⟩,⟨false,139579014⟩⟩, ⟨⟨true,14795200⟩,⟨true,14738261⟩⟩,
        ⟨⟨false,1569420⟩,⟨false,1576846⟩⟩, ⟨⟨true,168940⟩,⟨true,167966⟩⟩,
        ⟨⟨false,18049⟩,⟨false,18201⟩⟩, ⟨⟨true,1990⟩,⟨true,1929⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1179420762488⟩,⟨false,1179757202290⟩⟩,
        ⟨⟨true,122067078170⟩,⟨true,121955948323⟩⟩,
        ⟨⟨false,12690626002⟩,⟨false,12710696098⟩⟩, ⟨⟨true,1331757780⟩,⟨true,1328707034⟩⟩,
        ⟨⟨false,139941293⟩,⟨false,140368828⟩⟩, ⟨⟨true,14879815⟩,⟨true,14822590⟩⟩,
        ⟨⟨false,1578489⟩,⟨false,1585958⟩⟩, ⟨⟨true,169925⟩,⟨true,168946⟩⟩,
        ⟨⟨false,18157⟩,⟨false,18307⟩⟩, ⟨⟨true,2000⟩,⟨true,1943⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1988676623850⟩,⟨false,1989192379273⟩⟩, [
        ⟨⟨false,1980060403974⟩,⟨false,1980582560430⟩⟩,
        ⟨⟨true,181687462849⟩,⟨true,181510226507⟩⟩,
        ⟨⟨false,17169724808⟩,⟨false,17199070582⟩⟩, ⟨⟨true,1673077268⟩,⟨true,1668966553⟩⟩,
        ⟨⟨false,166014653⟩,⟨false,166552914⟩⟩, ⟨⟨true,16902945⟩,⟨true,16834688⟩⟩,
        ⟨⟨false,1734547⟩,⟨false,1743105⟩⟩, ⟨⟨true,182181⟩,⟨true,181069⟩⟩,
        ⟨⟨false,19077⟩,⟨false,19284⟩⟩, ⟨⟨true,2099⟩,⟨true,1989⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1988676623850⟩,⟨false,1989192379273⟩⟩,
        ⟨⟨true,182525113246⟩,⟨true,182347821946⟩⟩,
        ⟨⟨false,17253047453⟩,⟨false,17282467086⟩⟩, ⟨⟨true,1681541707⟩,⟨true,1677416402⟩⟩,
        ⟨⟨false,166885344⟩,⟨false,167425852⟩⟩, ⟨⟨true,16994170⟩,⟨true,16925597⟩⟩,
        ⟨⟨false,1744143⟩,⟨false,1752746⟩⟩, ⟨⟨true,183208⟩,⟨true,182092⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19395⟩⟩, ⟨⟨true,2109⟩,⟨true,2003⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2527643349161⟩,⟨false,2528244527177⟩⟩, [
        ⟨⟨false,2518445727063⟩,⟨false,2519054293522⟩⟩,
        ⟨⟨true,206302446447⟩,⟨true,206085854173⟩⟩,
        ⟨⟨false,18328973663⟩,⟨false,18362049805⟩⟩, ⟨⟨true,1729646277⟩,⟨true,1725254201⟩⟩,
        ⟨⟨false,168816333⟩,⟨false,169374076⟩⟩, ⟨⟨true,17046644⟩,⟨true,16977062⟩⟩,
        ⟨⟨false,1741893⟩,⟨false,1750571⟩⟩, ⟨⟨true,182596⟩,⟨true,181432⟩⟩,
        ⟨⟨false,19077⟩,⟨false,19332⟩⟩, ⟨⟨true,2131⟩,⟨true,1973⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2527643349161⟩,⟨false,2528244527177⟩⟩,
        ⟨⟨true,207168331188⟩,⟨true,206951679278⟩⟩,
        ⟨⟨false,18413701427⟩,⟨false,18446854454⟩⟩, ⟨⟨true,1738182438⟩,⟨true,1733775459⟩⟩,
        ⟨⟨false,169690716⟩,⟨false,170250733⟩⟩, ⟨⟨true,17138066⟩,⟨true,17068167⟩⟩,
        ⟨⟨false,1751498⟩,⟨false,1760221⟩⟩, ⟨⟨true,183623⟩,⟨true,182455⟩⟩,
        ⟨⟨false,19188⟩,⟨false,19443⟩⟩, ⟨⟨true,2141⟩,⟨true,1987⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2876058498330⟩,⟨false,2876693122642⟩⟩, [
        ⟨⟨false,2866800982817⟩,⟨false,2867443178953⟩⟩,
        ⟨⟨true,212066045225⟩,⟨true,211825785386⟩⟩,
        ⟨⟨false,18448071467⟩,⟨false,18482125383⟩⟩, ⟨⟨true,1732418136⟩,⟨true,1727991348⟩⟩,
        ⟨⟨false,168882879⟩,⟨false,169441848⟩⟩, ⟨⟨true,17048384⟩,⟨true,16978721⟩⟩,
        ⟨⟨false,1741916⟩,⟨false,1750642⟩⟩, ⟨⟨true,182628⟩,⟨true,181416⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19364⟩⟩, ⟨⟨true,2163⟩,⟨true,1957⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2876058498330⟩,⟨false,2876693122642⟩⟩,
        ⟨⟨true,212933308830⟩,⟨true,212692986532⟩⟩,
        ⟨⟨false,18532832690⟩,⟨false,18566963741⟩⟩, ⟨⟨true,1740955150⟩,⟨true,1736513449⟩⟩,
        ⟨⟨false,169757282⟩,⟨false,170318527⟩⟩, ⟨⟨true,17139807⟩,⟨true,17069827⟩⟩,
        ⟨⟨false,1751521⟩,⟨false,1760292⟩⟩, ⟨⟨true,183655⟩,⟨true,182439⟩⟩,
        ⟨⟨false,19172⟩,⟨false,19475⟩⟩, ⟨⟨true,2173⟩,⟨true,1971⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3094671892484⟩,⟨false,3095328339956⟩⟩, [
        ⟨⟨false,3085388450893⟩,⟨false,3086052596294⟩⟩,
        ⟨⟨true,209264445119⟩,⟨true,209009623887⟩⟩,
        ⟨⟨false,18499587410⟩,⟨false,18534049283⟩⟩, ⟨⟨true,1731336026⟩,⟨true,1726896196⟩⟩,
        ⟨⟨false,168907292⟩,⟨false,169466716⟩⟩, ⟨⟨true,17047824⟩,⟨true,16978106⟩⟩,
        ⟨⟨false,1741911⟩,⟨false,1750685⟩⟩, ⟨⟨true,182644⟩,⟨true,181384⟩⟩,
        ⟨⟨false,19045⟩,⟨false,19396⟩⟩, ⟨⟨true,2179⟩,⟨true,1925⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3094671892484⟩,⟨false,3095328339956⟩⟩,
        ⟨⟨true,210131162665⟩,⟨true,209876282325⟩⟩,
        ⟨⟨false,18584360925⟩,⟨false,18618899992⟩⟩, ⟨⟨true,1739872747⟩,⟨true,1735418005⟩⟩,
        ⟨⟨false,169781702⟩,⟨false,170343402⟩⟩, ⟨⟨true,17139247⟩,⟨true,17069212⟩⟩,
        ⟨⟨false,1751516⟩,⟨false,1760335⟩⟩, ⟨⟨true,183671⟩,⟨true,182407⟩⟩,
        ⟨⟨false,19156⟩,⟨false,19507⟩⟩, ⟨⟨true,2189⟩,⟨true,1939⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3227808846624⟩,⟨false,3228489460293⟩⟩, [
        ⟨⟨false,3218400827527⟩,⟨false,3219089460676⟩⟩,
        ⟨⟨true,203629514622⟩,⟨true,203365490979⟩⟩,
        ⟨⟨false,18747935167⟩,⟨false,18783099847⟩⟩, ⟨⟨true,1719986870⟩,⟨true,1715498626⟩⟩,
        ⟨⟨false,169442822⟩,⟨false,170005497⟩⟩, ⟨⟨true,17021861⟩,⟨true,16951903⟩⟩,
        ⟨⟨false,1743180⟩,⟨false,1752010⟩⟩, ⟨⟨true,182602⟩,⟨true,181294⟩⟩,
        ⟨⟨false,19029⟩,⟨false,19428⟩⟩, ⟨⟨true,2195⟩,⟨true,1893⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3227808846624⟩,⟨false,3228489460293⟩⟩,
        ⟨⟨true,204490538034⟩,⟨true,204226463684⟩⟩,
        ⟨⟨false,18832977499⟩,⟨false,18868219220⟩⟩, ⟨⟨true,1728510561⟩,⟨true,1724007367⟩⟩,
        ⟨⟨false,170317880⟩,⟨false,170882834⟩⟩, ⟨⟨true,17113253⟩,⟨true,17042977⟩⟩,
        ⟨⟨false,1752787⟩,⟨false,1761662⟩⟩, ⟨⟨true,183629⟩,⟨true,182317⟩⟩,
        ⟨⟨false,19140⟩,⟨false,19539⟩⟩, ⟨⟨true,2205⟩,⟨true,1907⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3306509645917⟩,⟨false,3307211081243⟩⟩, [
        ⟨⟨false,3296894161167⟩,⟨false,3297603925452⟩⟩,
        ⟨⟨true,197970838685⟩,⟨true,197700885391⟩⟩,
        ⟨⟨false,19161593384⟩,⟨false,19197531259⟩⟩, ⟨⟨true,1689329889⟩,⟨true,1684762257⟩⟩,
        ⟨⟨false,171744850⟩,⟨false,172315571⟩⟩, ⟨⟨true,16846845⟩,⟨true,16776064⟩⟩,
        ⟨⟨false,1756626⟩,⟨false,1765567⟩⟩, ⟨⟨true,181580⟩,⟨true,180216⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19535⟩⟩, ⟨⟨true,2210⟩,⟨true,1860⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3306509645917⟩,⟨false,3307211081243⟩⟩,
        ⟨⟨true,198816487265⟩,⟨true,198546492378⟩⟩,
        ⟨⟨false,19247790427⟩,⟨false,19283805345⟩⟩, ⟨⟨true,1697765767⟩,⟨true,1693183121⟩⟩,
        ⟨⟨false,172626662⟩,⟨false,173199678⟩⟩, ⟨⟨true,16937713⟩,⟨true,16866611⟩⟩,
        ⟨⟨false,1766277⟩,⟨false,1775262⟩⟩, ⟨⟨true,182601⟩,⟨true,181237⟩⟩,
        ⟨⟨false,19199⟩,⟨false,19646⟩⟩, ⟨⟨true,2220⟩,⟨true,1874⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3351665940243⟩,⟨false,3352383134577⟩⟩, [
        ⟨⟨false,3341814259541⟩,⟨false,3342540004066⟩⟩,
        ⟨⟨true,193389341422⟩,⟨true,193115528055⟩⟩,
        ⟨⟨false,19632149325⟩,⟨false,19668774106⟩⟩, ⟨⟨true,1640657831⟩,⟨true,1635991850⟩⟩,
        ⟨⟨false,176814401⟩,⟨false,177398040⟩⟩, ⟨⟨true,16315260⟩,⟨true,16242751⟩⟩,
        ⟨⟨false,1812723⟩,⟨false,1821911⟩⟩, ⟨⟨true,175644⟩,⟨true,174205⟩⟩,
        ⟨⟨false,19702⟩,⟨false,20199⟩⟩, ⟨⟨true,2164⟩,⟨true,1765⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3351665940243⟩,⟨false,3352383134577⟩⟩,
        ⟨⟨true,194210559355⟩,⟨true,193936711117⟩⟩,
        ⟨⟨false,19720891094⟩,⟨false,19757593554⟩⟩, ⟨⟨true,1648826829⟩,⟨true,1644145648⟩⟩,
        ⟨⟨false,177724384⟩,⟨false,178310355⟩⟩, ⟨⟨true,16403135⟩,⟨true,16330300⟩⟩,
        ⟨⟨false,1822696⟩,⟨false,1831925⟩⟩, ⟨⟨true,176629⟩,⟨true,175192⟩⟩,
        ⟨⟨false,19816⟩,⟨false,20312⟩⟩, ⟨⟨true,2173⟩,⟨true,1779⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3175679367796⟩,⟨false,3177039189845⟩⟩, [
        ⟨⟨false,3157757379462⟩,⟨false,3159123433830⟩⟩,
        ⟨⟨true,335111401319⟩,⟨true,334751793064⟩⟩,
        ⟨⟨false,35702651919⟩,⟨false,35765497884⟩⟩, ⟨⟨true,3839711648⟩,⟨true,3830171509⟩⟩,
        ⟨⟨false,413209398⟩,⟨false,414558990⟩⟩, ⟨⟨true,44999956⟩,⟨true,44816778⟩⟩,
        ⟨⟨false,4885468⟩,⟨false,4909695⟩⟩, ⟨⟨true,538270⟩,⟨true,535092⟩⟩,
        ⟨⟨false,58855⟩,⟨false,59294⟩⟩, ⟨⟨true,6574⟩,⟨true,6483⟩⟩,
        ⟨⟨false,697⟩,⟨false,752⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3175679367796⟩,⟨false,3177039189845⟩⟩,
        ⟨⟨true,337034863922⟩,⟨true,336674519844⟩⟩,
        ⟨⟨false,35910087458⟩,⟨false,35973173106⟩⟩, ⟨⟨true,3862255205⟩,⟨true,3852670721⟩⟩,
        ⟨⟨false,415662115⟩,⟨false,417018650⟩⟩, ⟨⟨true,45269617⟩,⟨true,45085435⟩⟩,
        ⟨⟨false,4915027⟩,⟨false,4939397⟩⟩, ⟨⟨true,541554⟩,⟨true,538362⟩⟩,
        ⟨⟨false,59217⟩,⟨false,59660⟩⟩, ⟨⟨true,6615⟩,⟨true,6526⟩⟩,
        ⟨⟨false,701⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4831363562195⟩,⟨false,4833314723413⟩⟩, [
        ⟨⟨false,4808488762260⟩,⟨false,4810449412317⟩⟩,
        ⟨⟨true,462207439340⟩,⟨true,461688947465⟩⟩,
        ⟨⟨false,45578559009⟩,⟨false,45663357929⟩⟩, ⟨⟨true,4619107960⟩,⟨true,4607025067⟩⟩,
        ⟨⟨false,474945456⟩,⟨false,476566874⟩⟩, ⟨⟨true,49980244⟩,⟨true,49769239⟩⟩,
        ⟨⟨false,5286162⟩,⟨false,5313191⟩⟩, ⟨⟨true,571233⟩,⟨true,567750⟩⟩,
        ⟨⟨false,61521⟩,⟨false,62022⟩⟩, ⟨⟨true,6824⟩,⟨true,6679⟩⟩,
        ⟨⟨false,694⟩,⟨false,797⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4831363562195⟩,⟨false,4833314723413⟩⟩,
        ⟨⟨true,464520663369⟩,⟨true,464001280199⟩⟩,
        ⟨⟨false,45816957163⟩,⟨false,45902043071⟩⟩, ⟨⟨true,4644142199⟩,⟨true,4632008177⟩⟩,
        ⟨⟨false,477599152⟩,⟨false,479228322⟩⟩, ⟨⟨true,50266380⟩,⟨true,50054285⟩⟩,
        ⟨⟨false,5317066⟩,⟨false,5344248⟩⟩, ⟨⟨true,574628⟩,⟨true,571132⟩⟩,
        ⟨⟨false,61893⟩,⟨false,62397⟩⟩, ⟨⟨true,6868⟩,⟨true,6723⟩⟩,
        ⟨⟨false,698⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5666352382144⟩,⟨false,5668543064532⟩⟩, [
        ⟨⟨false,5642504048181⟩,⟨false,5644705386755⟩⟩,
        ⟨⟨true,501899394372⟩,⟨true,501311776734⟩⟩,
        ⟨⟨false,47519920420⟩,⟨false,47611272833⟩⟩, ⟨⟨true,4717321075⟩,⟨true,4704732670⟩⟩,
        ⟨⟨false,479976594⟩,⟨false,481633963⟩⟩, ⟨⟨true,50246775⟩,⟨true,50033287⟩⟩,
        ⟨⟨false,5300228⟩,⟨false,5327452⟩⟩, ⟨⟨true,572026⟩,⟨true,568488⟩⟩,
        ⟨⟨false,61541⟩,⟨false,62090⟩⟩, ⟨⟨true,6856⟩,⟨true,6663⟩⟩,
        ⟨⟨false,678⟩,⟨false,829⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5666352382144⟩,⟨false,5668543064532⟩⟩,
        ⟨⟨true,504261647564⟩,⟨true,503673106879⟩⟩,
        ⟨⟨false,47760841578⟩,⟨false,47852487612⟩⟩, ⟨⟨true,4742488372⟩,⟨true,4729848205⟩⟩,
        ⟨⟨false,482637351⟩,⟨false,484302523⟩⟩, ⟨⟨true,50533295⟩,⟨true,50318716⟩⟩,
        ⟨⟨false,5331151⟩,⟨false,5358530⟩⟩, ⟨⟨true,575423⟩,⟨true,571872⟩⟩,
        ⟨⟨false,61913⟩,⟨false,62465⟩⟩, ⟨⟨true,6900⟩,⟨true,6707⟩⟩,
        ⟨⟨false,682⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6073682039708⟩,⟨false,6075961232404⟩⟩, [
        ⟨⟨false,6049753813574⟩,⟨false,6052043835356⟩⟩,
        ⟨⟨true,509196967841⟩,⟨true,508579347456⟩⟩,
        ⟨⟨false,47678855652⟩,⟨false,47771511908⟩⟩, ⟨⟨true,4721184669⟩,⟨true,4708547740⟩⟩,
        ⟨⟨false,480073059⟩,⟨false,481732197⟩⟩, ⟨⟨true,50249378⟩,⟨true,50035792⟩⟩,
        ⟨⟨false,5300275⟩,⟨false,5327549⟩⟩, ⟨⟨true,572058⟩,⟨true,568472⟩⟩,
        ⟨⟨false,61525⟩,⟨false,62122⟩⟩, ⟨⟨true,6888⟩,⟨true,6647⟩⟩,
        ⟨⟨false,662⟩,⟨false,861⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6073682039708⟩,⟨false,6075961232404⟩⟩,
        ⟨⟨true,511561143681⟩,⟨true,510942594900⟩⟩,
        ⟨⟨false,47919825294⟩,⟨false,48012775567⟩⟩, ⟨⟨true,4746353250⟩,⟨true,4733664545⟩⟩,
        ⟨⟨false,482733848⟩,⟨false,484400790⟩⟩, ⟨⟨true,50535899⟩,⟨true,50321222⟩⟩,
        ⟨⟨false,5331198⟩,⟨false,5358627⟩⟩, ⟨⟨true,575455⟩,⟨true,571856⟩⟩,
        ⟨⟨false,61897⟩,⟨false,62497⟩⟩, ⟨⟨true,6932⟩,⟨true,6691⟩⟩,
        ⟨⟨false,666⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6265883735314⟩,⟨false,6268205902781⟩⟩, [
        ⟨⟨false,6241934455987⟩,⟨false,6244267558705⟩⟩,
        ⟨⟨true,506887068626⟩,⟨true,506256201826⟩⟩,
        ⟨⟨false,47720688786⟩,⟨false,47813669350⟩⟩, ⟨⟨true,4720311720⟩,⟨true,4707664680⟩⟩,
        ⟨⟨false,480092727⟩,⟨false,481752221⟩⟩, ⟨⟨true,50248932⟩,⟨true,50035294⟩⟩,
        ⟨⟨false,5300267⟩,⟨false,5327589⟩⟩, ⟨⟨true,572075⟩,⟨true,568441⟩⟩,
        ⟨⟨false,61509⟩,⟨false,62154⟩⟩, ⟨⟨true,6905⟩,⟨true,6616⟩⟩,
        ⟨⟨false,646⟩,⟨false,893⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6265883735314⟩,⟨false,6268205902781⟩⟩,
        ⟨⟨true,509250804140⟩,⟨true,508619011481⟩⟩,
        ⟨⟨false,47961668349⟩,⟨false,48054942935⟩⟩, ⟨⟨true,4745480069⟩,⟨true,4732781249⟩⟩,
        ⟨⟨false,482753522⟩,⟨false,484420818⟩⟩, ⟨⟨true,50535453⟩,⟨true,50320723⟩⟩,
        ⟨⟨false,5331190⟩,⟨false,5358667⟩⟩, ⟨⟨true,575472⟩,⟨true,571825⟩⟩,
        ⟨⟨false,61881⟩,⟨false,62529⟩⟩, ⟨⟨true,6949⟩,⟨true,6660⟩⟩,
        ⟨⟨false,650⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6353605897887⟩,⟨false,6355956818755⟩⟩, [
        ⟨⟨false,6329574971898⟩,⟨false,6331937041011⟩⟩,
        ⟨⟨true,503186569534⟩,⟨true,502549667992⟩⟩,
        ⟨⟨false,47883445035⟩,⟨false,47976897381⟩⟩, ⟨⟨true,4712873762⟩,⟨true,4700196762⟩⟩,
        ⟨⟨false,480444437⟩,⟨false,482105935⟩⟩, ⟨⟨true,50231814⟩,⟨true,50018016⟩⟩,
        ⟨⟨false,5301098⟩,⟨false,5328477⟩⟩, ⟨⟨true,572056⟩,⟨true,568373⟩⟩,
        ⟨⟨false,61493⟩,⟨false,62186⟩⟩, ⟨⟨true,6921⟩,⟨true,6584⟩⟩,
        ⟨⟨false,630⟩,⟨false,925⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6353605897887⟩,⟨false,6355956818755⟩⟩,
        ⟨⟨true,505546574185⟩,⟨true,504908751283⟩⟩,
        ⟨⟨false,48124601105⟩,⟨false,48218347386⟩⟩, ⟨⟨true,4738033506⟩,⟨true,4725304723⟩⟩,
        ⟨⟨false,483105662⟩,⟨false,484774962⟩⟩, ⟨⟨true,50518312⟩,⟨true,50303423⟩⟩,
        ⟨⟨false,5332022⟩,⟨false,5359556⟩⟩, ⟨⟨true,575453⟩,⟨true,571757⟩⟩,
        ⟨⟨false,61865⟩,⟨false,62561⟩⟩, ⟨⟨true,6965⟩,⟨true,6628⟩⟩,
        ⟨⟨false,634⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6392333723609⟩,⟨false,6394701447675⟩⟩, [
        ⟨⟨false,6368199001040⟩,⟨false,6370578020607⟩⟩,
        ⟨⟨true,500379035694⟩,⟨true,499739267170⟩⟩,
        ⟨⟨false,48090402914⟩,⟨false,48184243432⟩⟩, ⟨⟨true,4697401190⟩,⟨true,4684683503⟩⟩,
        ⟨⟨false,481617193⟩,⟨false,483282608⟩⟩, ⟨⟨true,50141768⟩,⟨true,49927558⟩⟩,
        ⟨⟨false,5308080⟩,⟨false,5335538⟩⟩, ⟨⟨true,571528⟩,⟨true,567794⟩⟩,
        ⟨⟨false,61512⟩,⟨false,62253⟩⟩, ⟨⟨true,6937⟩,⟨true,6552⟩⟩,
        ⟨⟨false,614⟩,⟨false,957⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6392333723609⟩,⟨false,6394701447675⟩⟩,
        ⟨⟨true,502731280483⟩,⟨true,502090594831⟩⟩,
        ⟨⟨false,48332147160⟩,⟨false,48426281731⟩⟩, ⟨⟨true,4722515756⟩,⟨true,4709746255⟩⟩,
        ⟨⟨false,484281934⟩,⟨false,485955154⟩⟩, ⟨⟨true,50427990⟩,⟨true,50212689⟩⟩,
        ⟨⟨false,5339027⟩,⟨false,5366637⟩⟩, ⟨⟨true,574922⟩,⟨true,571176⟩⟩,
        ⟨⟨false,61884⟩,⟨false,62628⟩⟩, ⟨⟨true,6981⟩,⟨true,6596⟩⟩,
        ⟨⟨false,618⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6408872313087⟩,⟨false,6411248999392⟩⟩, [
        ⟨⟨false,6384648679761⟩,⟨false,6387036733677⟩⟩,
        ⟨⟨true,498678077735⟩,⟨true,498036732150⟩⟩,
        ⟨⟨false,48267532253⟩,⟨false,48361628670⟩⟩, ⟨⟨true,4678824224⟩,⟨true,4666068635⟩⟩,
        ⟨⟨false,483579464⟩,⟨false,485249972⟩⟩, ⟨⟨true,49933040⟩,⟨true,49718161⟩⟩,
        ⟨⟨false,5330416⟩,⟨false,5358000⟩⟩, ⟨⟨true,569141⟩,⟨true,565347⟩⟩,
        ⟨⟨false,61748⟩,⟨false,62540⟩⟩, ⟨⟨true,6933⟩,⟨true,6500⟩⟩,
        ⟨⟨false,598⟩,⟨false,989⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6408872313087⟩,⟨false,6411248999392⟩⟩,
        ⟨⟨true,501020996869⟩,⟨true,500378737190⟩⟩,
        ⟨⟨false,48510261524⟩,⟨false,48604652373⟩⟩, ⟨⟨true,4703834003⟩,⟨true,4691026507⟩⟩,
        ⟨⟨false,486255430⟩,⟨false,487933757⟩⟩, ⟨⟨true,50218051⟩,⟨true,50002077⟩⟩,
        ⟨⟨false,5361495⟩,⟨false,5389229⟩⟩, ⟨⟨true,572518⟩,⟨true,568717⟩⟩,
        ⟨⟨false,62123⟩,⟨false,62916⟩⟩, ⟨⟨true,6977⟩,⟨true,6544⟩⟩,
        ⟨⟨false,602⟩,⟨false,994⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,549755813888⟩,⟨false,560328041078⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,549755813888⟩,⟨false,560328041078⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z78B0
