import Discharge.CalEarly.P2Z101D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z101B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z101D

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

private def midA : Iv := ⟨⟨false,14956975400026⟩,⟨false,14959055950552⟩⟩
private def halfA : Iv := ⟨⟨false,3802802528440⟩,⟨false,3802850801404⟩⟩
private def midB : Iv := ⟨⟨false,22777758369750⟩,⟨false,22779955574191⟩⟩
private def halfB : Iv := ⟨⟨false,4017980441279⟩,⟨false,4018048822240⟩⟩
private def midDiff : Iv := ⟨⟨true,7820899623641⟩,⟨true,7820782969722⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895454128273⟩,⟨true,3895388377394⟩⟩,
    ⟨⟨false,129459435024⟩,⟨false,129459872524⟩⟩, ⟨⟨false,831190284⟩,⟨false,831288476⟩⟩,
    ⟨⟨true,15588333⟩,⟨true,15587294⟩⟩, ⟨⟨true,781685⟩,⟨true,781616⟩⟩,
    ⟨⟨false,14773⟩,⟨false,14780⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895391094234⟩,⟨false,3895451443798⟩⟩,
    ⟨⟨false,132090291984⟩,⟨false,132091296300⟩⟩, ⟨⟨false,1183887477⟩,⟨false,1183985455⟩⟩,
    ⟨⟨true,13609122⟩,⟨true,13608973⟩⟩, ⟨⟨true,1051820⟩,⟨true,1051720⟩⟩,
    ⟨⟨false,10859⟩,⟨false,10864⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1192902997948⟩,⟨false,1193244827853⟩⟩, [
        ⟨⟨false,1186492958975⟩,⟨false,1186839213585⟩⟩,
        ⟨⟨true,122818046302⟩,⟨true,122702453425⟩⟩,
        ⟨⟨false,12769873193⟩,⟨false,12790768536⟩⟩, ⟨⟨true,1340341676⟩,⟨true,1337166489⟩⟩,
        ⟨⟨false,140849168⟩,⟨false,141293851⟩⟩, ⟨⟨true,14979994⟩,⟨true,14920528⟩⟩,
        ⟨⟨false,1589110⟩,⟨false,1596854⟩⟩, ⟨⟨true,171115⟩,⟨true,170103⟩⟩,
        ⟨⟨false,18282⟩,⟨false,18438⟩⟩, ⟨⟨true,2017⟩,⟨true,1954⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1192902997948⟩,⟨false,1193244827853⟩⟩,
        ⟨⟨true,123489313215⟩,⟨true,123373684623⟩⟩,
        ⟨⟨false,12840578751⟩,⟨false,12861533383⟩⟩, ⟨⟨true,1347844403⟩,⟨true,1344656738⟩⟩,
        ⟨⟨false,141646944⟩,⟨false,142093654⟩⟩, ⟨⟨true,15065697⟩,⟨true,15005930⟩⟩,
        ⟨⟨false,1598295⟩,⟨false,1606086⟩⟩, ⟨⟨true,172115⟩,⟨true,171094⟩⟩,
        ⟨⟨false,18389⟩,⟨false,18547⟩⟩, ⟨⟨true,2028⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2008820348046⟩,⟨false,2009343963555⟩⟩, [
        ⟨⟨false,2000108921982⟩,⟨false,2000639443411⟩⟩,
        ⟨⟨true,183615045284⟩,⟨true,183430575477⟩⟩,
        ⟨⟨false,17358502207⟩,⟨false,17389129511⟩⟩, ⟨⟨true,1692231719⟩,⟨true,1687939158⟩⟩,
        ⟨⟨false,167957197⟩,⟨false,168519222⟩⟩, ⟨⟨true,17107921⟩,⟨true,17036680⟩⟩,
        ⟨⟨false,1755827⟩,⟨false,1764744⟩⟩, ⟨⟨true,184487⟩,⟨true,183334⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19532⟩⟩, ⟨⟨true,2126⟩,⟨true,2014⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2008820348046⟩,⟨false,2009343963555⟩⟩,
        ⟨⟨true,184462243661⟩,⟨true,184277737360⟩⟩,
        ⟨⟨false,17442804164⟩,⟨false,17473506496⟩⟩, ⟨⟨true,1700798398⟩,⟨true,1696490824⟩⟩,
        ⟨⟨false,168838603⟩,⟨false,169402967⟩⟩, ⟨⟨true,17200304⟩,⟨true,17128727⟩⟩,
        ⟨⟨false,1765545⟩,⟨false,1774511⟩⟩, ⟨⟨true,185532⟩,⟨true,184367⟩⟩,
        ⟨⟨false,19432⟩,⟨false,19643⟩⟩, ⟨⟨true,2137⟩,⟨true,2026⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2550485845752⟩,⟨false,2551095930891⟩⟩, [
        ⟨⟨false,2541189644213⟩,⟨false,2541807687770⟩⟩,
        ⟨⟨true,208363406759⟩,⟨true,208137962766⟩⟩,
        ⟨⟨false,18524353669⟩,⟨false,18558859945⟩⟩, ⟨⟨true,1749149551⟩,⟨true,1744564937⟩⟩,
        ⟨⟨false,170776519⟩,⟨false,171358732⟩⟩, ⟨⟨true,17252603⟩,⟨true,17179988⟩⟩,
        ⟨⟨false,1763224⟩,⟨false,1772262⟩⟩, ⟨⟨true,184905⟩,⟨true,183701⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19580⟩⟩, ⟨⟨true,2158⟩,⟨true,1998⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2550485845752⟩,⟨false,2551095930891⟩⟩,
        ⟨⟨true,209239010681⟩,⟨true,209013526824⟩⟩,
        ⟨⟨false,18610069736⟩,⟨false,18644654093⟩⟩, ⟨⟨true,1757788431⟩,⟨true,1753188494⟩⟩,
        ⟨⟨false,171661642⟩,⟨false,172246220⟩⟩, ⟨⟨true,17345181⟩,⟨true,17272233⟩⟩,
        ⟨⟨false,1772954⟩,⟨false,1782038⟩⟩, ⟨⟨true,185950⟩,⟨true,184734⟩⟩,
        ⟨⟨false,19432⟩,⟨false,19691⟩⟩, ⟨⟨true,2169⟩,⟨true,2010⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2899513715067⟩,⟨false,2900157678731⟩⟩, [
        ⟨⟨false,2890157424940⟩,⟨false,2890809544986⟩⟩,
        ⟨⟨true,214142508094⟩,⟨true,213892452422⟩⟩,
        ⟨⟨false,18643811041⟩,⟨false,18679327336⟩⟩, ⟨⟨true,1751931739⟩,⟨true,1747311386⟩⟩,
        ⟨⟨false,170843312⟩,⟨false,171426786⟩⟩, ⟨⟨true,17254350⟩,⟨true,17181655⟩⟩,
        ⟨⟨false,1763247⟩,⟨false,1772334⟩⟩, ⟨⟨true,184937⟩,⟨true,183685⟩⟩,
        ⟨⟨false,19304⟩,⟨false,19612⟩⟩, ⟨⟨true,2190⟩,⟨true,1982⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2899513715067⟩,⟨false,2900157678731⟩⟩,
        ⟨⟨true,215019495723⟩,⟨true,214769397497⟩⟩,
        ⟨⟨false,18729560702⟩,⟨false,18765155324⟩⟩, ⟨⟨true,1760571475⟩,⟨true,1755935792⟩⟩,
        ⟨⟨false,171728456⟩,⟨false,172314294⟩⟩, ⟨⟨true,17346929⟩,⟨true,17273901⟩⟩,
        ⟨⟨false,1772977⟩,⟨false,1782110⟩⟩, ⟨⟨true,185982⟩,⟨true,184718⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19723⟩⟩, ⟨⟨true,2201⟩,⟨true,1994⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3117796069093⟩,⟨false,3118462062367⟩⟩, [
        ⟨⟨false,3108413914541⟩,⟨false,3109088197146⟩⟩,
        ⟨⟨true,211347554249⟩,⟨true,211082401262⟩⟩,
        ⟨⟨false,18695190361⟩,⟨false,18731127597⟩⟩, ⟨⟨true,1750852693⟩,⟨true,1746218949⟩⟩,
        ⟨⟨false,170867655⟩,⟨false,171451592⟩⟩, ⟨⟨true,17253793⟩,⟨true,17181042⟩⟩,
        ⟨⟨false,1763242⟩,⟨false,1772377⟩⟩, ⟨⟨true,184953⟩,⟨true,183653⟩⟩,
        ⟨⟨false,19288⟩,⟨false,19644⟩⟩, ⟨⟨true,2206⟩,⟨true,1950⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3117796069093⟩,⟨false,3118462062367⟩⟩,
        ⟨⟨true,212223997240⟩,⟨true,211958805095⟩⟩,
        ⟨⟨false,18780952275⟩,⟨false,18816967908⟩⟩, ⟨⟨true,1759492138⟩,⟨true,1754843063⟩⟩,
        ⟨⟨false,171752807⟩,⟨false,172339106⟩⟩, ⟨⟨true,17346372⟩,⟨true,17273287⟩⟩,
        ⟨⟨false,1772972⟩,⟨false,1782153⟩⟩, ⟨⟨true,185998⟩,⟨true,184686⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19755⟩⟩, ⟨⟨true,2217⟩,⟨true,1962⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3250292497209⟩,⟨false,3250982716451⟩⟩, [
        ⟨⟨false,3240786380756⟩,⟨false,3241485223558⟩⟩,
        ⟨⟨true,205740476679⟩,⟨true,205465829492⟩⟩,
        ⟨⟨false,18942282402⟩,⟨false,18978947474⟩⟩, ⟨⟨true,1739561912⟩,⟨true,1734878156⟩⟩,
        ⟨⟨false,171400394⟩,⟨false,171987681⟩⟩, ⟨⟨true,17227966⟩,⟨true,17154968⟩⟩,
        ⟨⟨false,1764503⟩,⟨false,1773696⟩⟩, ⟨⟨true,184912⟩,⟨true,183563⟩⟩,
        ⟨⟨false,19272⟩,⟨false,19676⟩⟩, ⟨⟨true,2222⟩,⟨true,1918⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3250292497209⟩,⟨false,3250982716451⟩⟩,
        ⟨⟨true,206611254217⟩,⟨true,206336576521⟩⟩,
        ⟨⟨false,19028311756⟩,⟨false,19065055080⟩⟩, ⟨⟨true,1748188388⟩,⟨true,1743489268⟩⟩,
        ⟨⟨false,172286191⟩,⟨false,172875846⟩⟩, ⟨⟨true,17320514⟩,⟨true,17247183⟩⟩,
        ⟨⟨false,1774236⟩,⟨false,1783474⟩⟩, ⟨⟨true,185957⟩,⟨true,184596⟩⟩,
        ⟨⟨false,19384⟩,⟨false,19787⟩⟩, ⟨⟨true,2233⟩,⟨true,1930⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3328353358211⟩,⟨false,3329064352093⟩⟩, [
        ⟨⟨false,3318641443626⟩,⟨false,3319361382173⟩⟩,
        ⟨⟨true,200127750259⟩,⟨true,199847024575⟩⟩,
        ⟨⟨false,19352587373⟩,⟨false,19390048035⟩⟩, ⟨⟨true,1709152842⟩,⟨true,1704387210⟩⟩,
        ⟨⟨false,173683869⟩,⟨false,174279440⟩⟩, ⟨⟨true,17054355⟩,⟨true,16980512⟩⟩,
        ⟨⟨false,1777843⟩,⟨false,1787150⟩⟩, ⟨⟨true,183895⟩,⟨true,182495⟩⟩,
        ⟨⟨false,19331⟩,⟨false,19783⟩⟩, ⟨⟨true,2237⟩,⟨true,1885⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3328353358211⟩,⟨false,3329064352093⟩⟩,
        ⟨⟨true,200983276266⟩,⟨true,200702529604⟩⟩,
        ⟨⟨false,19439762206⟩,⟨false,19477301131⟩⟩, ⟨⟨true,1717692204⟩,⟨true,1712911145⟩⟩,
        ⟨⟨false,174576364⟩,⟨false,175174322⟩⟩, ⟨⟨true,17146380⟩,⟨true,17072202⟩⟩,
        ⟨⟨false,1787617⟩,⟨false,1796968⟩⟩, ⟨⟨true,184939⟩,⟨true,183523⟩⟩,
        ⟨⟨false,19443⟩,⟨false,19894⟩⟩, ⟨⟨true,2248⟩,⟨true,1897⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3372991496984⟩,⟨false,3373718149892⟩⟩, [
        ⟨⟨false,3363046047325⟩,⟨false,3363781874859⟩⟩,
        ⟨⟨true,195598460221⟩,⟨true,195313805166⟩⟩,
        ⟨⟨false,19817819269⟩,⟨false,19855982174⟩⟩, ⟨⟨true,1661027451⟩,⟨true,1656161003⟩⟩,
        ⟨⟨false,178696917⟩,⟨false,179305744⟩⟩, ⟨⟨true,16528647⟩,⟨true,16453035⟩⟩,
        ⟨⟨false,1833324⟩,⟨false,1842886⟩⟩, ⟨⟨true,178022⟩,⟨true,176548⟩⟩,
        ⟨⟨false,19937⟩,⟨false,20441⟩⟩, ⟨⟨true,2192⟩,⟨true,1792⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3372991496984⟩,⟨false,3373718149892⟩⟩,
        ⟨⟨true,196429828794⟩,⟨true,196145159964⟩⟩,
        ⟨⟨false,19907510583⟩,⟨false,19945752387⟩⟩, ⟨⟨true,1669302871⟩,⟨true,1664420806⟩⟩,
        ⟨⟨false,179617276⟩,⟨false,180228531⟩⟩, ⟨⟨true,16617710⟩,⟨true,16541757⟩⟩,
        ⟨⟨false,1843416⟩,⟨false,1853022⟩⟩, ⟨⟨true,179032⟩,⟨true,177542⟩⟩,
        ⟨⟨false,20055⟩,⟨false,20555⟩⟩, ⟨⟨true,2203⟩,⟨true,1803⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3219451756380⟩,⟨false,3220837970612⟩⟩, [
        ⟨⟨false,3201267820831⟩,⟨false,3202660363901⟩⟩,
        ⟨⟨true,339870340493⟩,⟨true,339503919075⟩⟩,
        ⟨⟨false,36224252234⟩,⟨false,36288293289⟩⟩, ⟨⟨true,3897421228⟩,⟨true,3887697994⟩⟩,
        ⟨⟨false,419583092⟩,⟨false,420958880⟩⟩, ⟨⟨true,45712827⟩,⟨true,45526047⟩⟩,
        ⟨⟨false,4964721⟩,⟨false,4989440⟩⟩, ⟨⟨true,547223⟩,⟨true,543989⟩⟩,
        ⟨⟨false,59855⟩,⟨false,60305⟩⟩, ⟨⟨true,6688⟩,⟨true,6601⟩⟩,
        ⟨⟨false,711⟩,⟨false,767⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3219451756380⟩,⟨false,3220837970612⟩⟩,
        ⟨⟨true,341822708919⟩,⟨true,341455536188⟩⟩,
        ⟨⟨false,36434888768⟩,⟨false,36499174224⟩⟩, ⟨⟨true,3920321872⟩,⟨true,3910553424⟩⟩,
        ⟨⟨false,422075613⟩,⟨false,423458483⟩⟩, ⟨⟨true,45986974⟩,⟨true,45799173⟩⟩,
        ⟨⟨false,4994785⟩,⟨false,5019639⟩⟩, ⟨⟨true,550566⟩,⟨true,547309⟩⟩,
        ⟨⟨false,60226⟩,⟨false,60675⟩⟩, ⟨⟨true,6730⟩,⟨true,6639⟩⟩,
        ⟨⟨false,716⟩,⟨false,771⟩⟩, ⟨⟨true,109⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4891628903850⟩,⟨false,4893616147401⟩⟩, [
        ⟨⟨false,4868438092392⟩,⟨false,4870434963323⟩⟩,
        ⟨⟨true,468293711527⟩,⟨true,467765995003⟩⟩,
        ⟨⟨false,46207896006⟩,⟨false,46294223245⟩⟩, ⟨⟨true,4685690912⟩,⟨true,4673385904⟩⟩,
        ⟨⟨false,482049236⟩,⟨false,483701084⟩⟩, ⟨⟨true,50754327⟩,⟨true,50539278⟩⟩,
        ⟨⟨false,5370508⟩,⟨false,5398070⟩⟩, ⟨⟨true,580617⟩,⟨true,577077⟩⟩,
        ⟨⟨false,62556⟩,⟨false,63070⟩⟩, ⟨⟨true,6941⟩,⟨true,6804⟩⟩,
        ⟨⟨false,708⟩,⟨false,812⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4891628903850⟩,⟨false,4893616147401⟩⟩,
        ⟨⟨true,470640277254⟩,⟨true,470111651316⟩⟩,
        ⟨⟨false,46449861523⟩,⟨false,46536481214⟩⟩, ⟨⟨true,4711112838⟩,⟨true,4698755729⟩⟩,
        ⟨⟨false,484745295⟩,⟨false,486405041⟩⟩, ⟨⟨true,51045166⟩,⟨true,50829008⟩⟩,
        ⟨⟨false,5401937⟩,⟨false,5429643⟩⟩, ⟨⟨true,584075⟩,⟨true,580509⟩⟩,
        ⟨⟨false,62936⟩,⟨false,63449⟩⟩, ⟨⟨true,6983⟩,⟨true,6842⟩⟩,
        ⟨⟨false,713⟩,⟨false,816⟩⟩, ⟨⟨true,141⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5731712308854⟩,⟨false,5733942358750⟩⟩, [
        ⟨⟨false,5707540873313⟩,⟨false,5709781729647⟩⟩,
        ⟨⟨true,508251914207⟩,⟨true,507654296859⟩⟩,
        ⟨⟨false,48163378562⟩,⟨false,48256332683⟩⟩, ⟨⟨true,4784673920⟩,⟨true,4771857646⟩⟩,
        ⟨⟨false,487122345⟩,⟨false,488810561⟩⟩, ⟨⟨true,51023222⟩,⟨true,50805663⟩⟩,
        ⟨⟨false,5384704⟩,⟨false,5412465⟩⟩, ⟨⟨true,581418⟩,⟨true,577824⟩⟩,
        ⟨⟨false,62576⟩,⟨false,63138⟩⟩, ⟨⟨true,6973⟩,⟨true,6788⟩⟩,
        ⟨⟨false,692⟩,⟨false,844⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5731712308854⟩,⟨false,5733942358750⟩⟩,
        ⟨⟨true,510647893070⟩,⟨true,510049334212⟩⟩,
        ⟨⟨false,48407888151⟩,⟨false,48501141434⟩⟩, ⟨⟨true,4810230084⟩,⟨true,4797361066⟩⟩,
        ⟨⟨false,489825526⟩,⟨false,491521698⟩⟩, ⟨⟨true,51314451⟩,⟨true,51095777⟩⟩,
        ⟨⟨false,5416157⟩,⟨false,5444058⟩⟩, ⟨⟨true,584878⟩,⟨true,581257⟩⟩,
        ⟨⟨false,62956⟩,⟨false,63517⟩⟩, ⟨⟨true,7015⟩,⟨true,6826⟩⟩,
        ⟨⟨false,697⟩,⟨false,848⟩⟩, ⟨⟨true,173⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6139939752828⟩,⟨false,6142259354030⟩⟩, [
        ⟨⟨false,6115688101694⟩,⟨false,6118018683817⟩⟩,
        ⟨⟨true,515573537601⟩,⟨true,514945707868⟩⟩,
        ⟨⟨false,48322954355⟩,⟨false,48417221485⟩⟩, ⟨⟨true,4788555651⟩,⟨true,4775690500⟩⟩,
        ⟨⟨false,487219314⟩,⟨false,488909316⟩⟩, ⟨⟨true,51025842⟩,⟨true,50808184⟩⟩,
        ⟨⟨false,5384751⟩,⟨false,5412562⟩⟩, ⟨⟨true,581450⟩,⟨true,577808⟩⟩,
        ⟨⟨false,62560⟩,⟨false,63170⟩⟩, ⟨⟨true,7005⟩,⟨true,6772⟩⟩,
        ⟨⟨false,676⟩,⟨false,876⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6139939752828⟩,⟨false,6142259354030⟩⟩,
        ⟨⟨true,517971448105⟩,⟨true,517342671492⟩⟩,
        ⟨⟨false,48567512689⟩,⟨false,48662079374⟩⟩, ⟨⟨true,4814113107⟩,⟨true,4801195198⟩⟩,
        ⟨⟨false,489922529⟩,⟨false,491620490⟩⟩, ⟨⟨true,51317071⟩,⟨true,51098298⟩⟩,
        ⟨⟨false,5416204⟩,⟨false,5444155⟩⟩, ⟨⟨true,584910⟩,⟨true,581241⟩⟩,
        ⟨⟨false,62940⟩,⟨false,63549⟩⟩, ⟨⟨true,7047⟩,⟨true,6810⟩⟩,
        ⟨⟨false,681⟩,⟨false,880⟩⟩, ⟨⟨true,205⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6331808936391⟩,⟨false,6334171842478⟩⟩, [
        ⟨⟨false,6307536286372⟩,⟨false,6309910279917⟩⟩,
        ⟨⟨true,513269414448⟩,⟨true,512628305226⟩⟩,
        ⟨⟨false,48364678342⟩,⟨false,48459270120⟩⟩, ⟨⟨true,4787684969⟩,⟨true,4774809708⟩⟩,
        ⟨⟨false,487238930⟩,⟨false,488929289⟩⟩, ⟨⟨true,51025396⟩,⟨true,50807688⟩⟩,
        ⟨⟨false,5384742⟩,⟨false,5412602⟩⟩, ⟨⟨true,581467⟩,⟨true,577777⟩⟩,
        ⟨⟨false,62544⟩,⟨false,63202⟩⟩, ⟨⟨true,7022⟩,⟨true,6741⟩⟩,
        ⟨⟨false,660⟩,⟨false,908⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6331808936391⟩,⟨false,6334171842478⟩⟩,
        ⟨⟨true,515666885766⟩,⟨true,515024832190⟩⟩,
        ⟨⟨false,48609246577⟩,⟨false,48704137908⟩⟩, ⟨⟨true,4813242192⟩,⟨true,4800314172⟩⟩,
        ⟨⟨false,489942152⟩,⟨false,491640470⟩⟩, ⟨⟨true,51316625⟩,⟨true,51097801⟩⟩,
        ⟨⟨false,5416195⟩,⟨false,5444195⟩⟩, ⟨⟨true,584927⟩,⟨true,581210⟩⟩,
        ⟨⟨false,62924⟩,⟨false,63581⟩⟩, ⟨⟨true,7064⟩,⟨true,6779⟩⟩,
        ⟨⟨false,665⟩,⟨false,912⟩⟩, ⟨⟨true,222⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6419031044574⟩,⟨false,6421422753364⟩⟩, [
        ⟨⟨false,6394677203629⟩,⟨false,6397080212629⟩⟩,
        ⟨⟨true,509589836730⟩,⟨true,508942705851⟩⟩,
        ⟨⟨false,48526524143⟩,⟨false,48621587084⟩⟩, ⟨⟨true,4780287985⟩,⟨true,4767382824⟩⟩,
        ⟨⟨false,487588739⟩,⟨false,489281104⟩⟩, ⟨⟨true,51008367⟩,⟨true,50790500⟩⟩,
        ⟨⟨false,5385569⟩,⟨false,5413485⟩⟩, ⟨⟨true,581448⟩,⟨true,577709⟩⟩,
        ⟨⟨false,62528⟩,⟨false,63234⟩⟩, ⟨⟨true,7038⟩,⟨true,6709⟩⟩,
        ⟨⟨false,644⟩,⟨false,940⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6419031044574⟩,⟨false,6421422753364⟩⟩,
        ⟨⟨true,511983597708⟩,⟨true,511335526953⟩⟩,
        ⟨⟨false,48771267938⟩,⟨false,48866630341⟩⟩, ⟨⟨true,4805836659⟩,⟨true,4792878720⟩⟩,
        ⟨⟨false,490292388⟩,⟨false,491992712⟩⟩, ⟨⟨true,51299574⟩,⟨true,51080590⟩⟩,
        ⟨⟨false,5417022⟩,⟨false,5445080⟩⟩, ⟨⟨true,584908⟩,⟨true,581142⟩⟩,
        ⟨⟨false,62908⟩,⟨false,63613⟩⟩, ⟨⟨true,7080⟩,⟨true,6747⟩⟩,
        ⟨⟨false,649⟩,⟨false,944⟩⟩, ⟨⟨true,238⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6457382959619⟩,⟨false,6459791415448⟩⟩, [
        ⟨⟨false,6432926288649⟩,⟨false,6435346191137⟩⟩,
        ⟨⟨true,506809011784⟩,⟨true,506159031258⟩⟩,
        ⟨⟨false,48731553460⟩,⟨false,48827002337⟩⟩, ⟨⟨true,4764956529⟩,⟨true,4752010890⟩⟩,
        ⟨⟨false,488751041⟩,⟨false,490447302⟩⟩, ⟨⟨true,50919105⟩,⟨true,50700827⟩⟩,
        ⟨⟨false,5392491⟩,⟨false,5420484⟩⟩, ⟨⟨true,580925⟩,⟨true,577136⟩⟩,
        ⟨⟨false,62547⟩,⟨false,63301⟩⟩, ⟨⟨true,7054⟩,⟨true,6677⟩⟩,
        ⟨⟨false,628⟩,⟨false,972⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6457382959619⟩,⟨false,6459791415448⟩⟩,
        ⟨⟨true,509195083621⟩,⟨true,508544167430⟩⟩,
        ⟨⟨false,48976880191⟩,⟨false,49072628650⟩⟩, ⟨⟨true,4790460417⟩,⟨true,4777461970⟩⟩,
        ⟨⟨false,491458176⟩,⟨false,493162400⟩⟩, ⟨⟨true,51210039⟩,⟨true,50990644⟩⟩,
        ⟨⟨false,5423966⟩,⟨false,5452103⟩⟩, ⟨⟨true,584384⟩,⟨true,580566⟩⟩,
        ⟨⟨false,62927⟩,⟨false,63680⟩⟩, ⟨⟨true,7096⟩,⟨true,6715⟩⟩,
        ⟨⟨false,633⟩,⟨false,976⟩⟩, ⟨⟨true,254⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6473694183462⟩,⟨false,6476111529536⟩⟩, [
        ⟨⟨false,6449149777199⟩,⟨false,6451578641325⟩⟩,
        ⟨⟨true,505130997169⟩,⟨true,504479453319⟩⟩,
        ⟨⟨false,48906340144⟩,⟨false,49002042311⟩⟩, ⟨⟨true,4746620385⟩,⟨true,4733637197⟩⟩,
        ⟨⟨false,490688388⟩,⟨false,492389703⟩⟩, ⟨⟨true,50712973⟩,⟨true,50494027⟩⟩,
        ⟨⟨false,5414556⟩,⟨false,5442674⟩⟩, ⟨⟨true,578566⟩,⟨true,574720⟩⟩,
        ⟨⟨false,62782⟩,⟨false,63585⟩⟩, ⟨⟨true,7050⟩,⟨true,6625⟩⟩,
        ⟨⟨false,612⟩,⟨false,1004⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6473694183462⟩,⟨false,6476111529536⟩⟩,
        ⟨⟨true,507507864186⟩,⟨true,506855387686⟩⟩,
        ⟨⟨false,49152639395⟩,⟨false,49248641518⟩⟩, ⟨⟨true,4772020784⟩,⟨true,4758984699⟩⟩,
        ⟨⟨false,493406615⟩,⟨false,495115904⟩⟩, ⟨⟨true,51002711⟩,⟨true,50782645⟩⟩,
        ⟨⟨false,5446159⟩,⟨false,5474423⟩⟩, ⟨⟨true,582012⟩,⟨true,578135⟩⟩,
        ⟨⟨false,63163⟩,⟨false,63964⟩⟩, ⟨⟨true,7092⟩,⟨true,6663⟩⟩,
        ⟨⟨false,617⟩,⟨false,1008⟩⟩, ⟨⟨true,270⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1036078264635⟩,⟨false,1046650491825⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1036078264635⟩,⟨false,1046650491825⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z101B0
