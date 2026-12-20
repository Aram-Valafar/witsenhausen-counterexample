import Discharge.CalEarly.P2Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z80B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z80D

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

private def midA : Iv := ⟨⟨false,14869615749162⟩,⟨false,14871695212216⟩⟩
private def halfA : Iv := ⟨⟨false,3800780701753⟩,⟨false,3800828715813⟩⟩
private def midB : Iv := ⟨⟨false,22685509408603⟩,⟨false,22687705062792⟩⟩
private def halfB : Iv := ⟨⟨false,4015112957682⟩,⟨false,4015181134767⟩⟩
private def midDiff : Iv := ⟨⟨true,7816009850577⟩,⟨true,7815893659438⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892922522186⟩,⟨true,3892859280208⟩⟩,
    ⟨⟨false,129441189359⟩,⟨false,129441620902⟩⟩, ⟨⟨false,827085554⟩,⟨false,827183636⟩⟩,
    ⟨⟨true,15630094⟩,⟨true,15629062⟩⟩, ⟨⟨true,779027⟩,⟨true,778957⟩⟩,
    ⟨⟨false,14843⟩,⟨false,14849⟩⟩, ⟨⟨false,821⟩,⟨false,825⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892860854577⟩,⟨false,3892920980270⟩⟩,
    ⟨⟨false,132048253553⟩,⟨false,132049251364⟩⟩, ⟨⟨false,1179774963⟩,⟨false,1179872839⟩⟩,
    ⟨⟨true,13613480⟩,⟨true,13613339⟩⟩, ⟨⟨true,1047858⟩,⟨true,1047758⟩⟩,
    ⟨⟨false,10894⟩,⟨false,10898⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1180585956780⟩,⟨false,1180922861373⟩⟩, [
        ⟨⟨false,1174244578188⟩,⟨false,1174585597252⟩⟩,
        ⟨⟨true,121525995176⟩,⟨true,121414525724⟩⟩,
        ⟨⟨false,12633656515⟩,⟨false,12653744392⟩⟩, ⟨⟨true,1325728855⟩,⟨true,1322678465⟩⟩,
        ⟨⟨false,139299893⟩,⟨false,139727118⟩⟩, ⟨⟨true,14811161⟩,⟨true,14753998⟩⟩,
        ⟨⟨false,1571119⟩,⟨false,1578575⟩⟩, ⟨⟨true,169127⟩,⟨true,168153⟩⟩,
        ⟨⟨false,18071⟩,⟨false,18224⟩⟩, ⟨⟨true,1991⟩,⟨true,1931⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1180585956780⟩,⟨false,1180922861373⟩⟩,
        ⟨⟨true,122189972020⟩,⟨true,122078454619⟩⟩,
        ⟨⟨false,12703581247⟩,⟨false,12723727526⟩⟩, ⟨⟨true,1333147331⟩,⟨true,1330084793⟩⟩,
        ⟨⟨false,140088607⟩,⟨false,140517792⟩⟩, ⟨⟨true,14895866⟩,⟨true,14838420⟩⟩,
        ⟨⟨false,1580197⟩,⟨false,1587694⟩⟩, ⟨⟨true,170111⟩,⟨true,169133⟩⟩,
        ⟨⟨false,18174⟩,⟨false,18330⟩⟩, ⟨⟨true,2002⟩,⟨true,1944⟩⟩,
        ⟨⟨false,189⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1990418354200⟩,⟨false,1990934787640⟩⟩, [
        ⟨⟨false,1981793906757⟩,⟨false,1982316784744⟩⟩,
        ⟨⟨true,181854084544⟩,⟨true,181676224517⟩⟩,
        ⟨⟨false,17186038923⟩,⟨false,17215495162⟩⟩, ⟨⟨true,1674732177⟩,⟨true,1670605782⟩⟩,
        ⟨⟨false,166182456⟩,⟨false,166722762⟩⟩, ⟨⟨true,16920649⟩,⟨true,16852131⟩⟩,
        ⟨⟨false,1736382⟩,⟨false,1744975⟩⟩, ⟨⟨true,182380⟩,⟨true,181268⟩⟩,
        ⟨⟨false,19099⟩,⟨false,19309⟩⟩, ⟨⟨true,2100⟩,⟨true,1991⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1990418354200⟩,⟨false,1990934787640⟩⟩,
        ⟨⟨true,182692559879⟩,⟨true,182514646486⟩⟩,
        ⟨⟨false,17269446168⟩,⟨false,17298976353⟩⟩, ⟨⟨true,1683205437⟩,⟨true,1679064428⟩⟩,
        ⟨⟨false,167054069⟩,⟨false,167596632⟩⟩, ⟨⟨true,17011972⟩,⟨true,16943140⟩⟩,
        ⟨⟨false,1745989⟩,⟨false,1754625⟩⟩, ⟨⟨true,183404⟩,⟨true,182288⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19418⟩⟩, ⟨⟨true,2111⟩,⟨true,2004⟩⟩,
        ⟨⟨false,175⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2529618984296⟩,⟨false,2530220930799⟩⟩, [
        ⟨⟨false,2520412842444⟩,⟨false,2521022226541⟩⟩,
        ⟨⟨true,206480624461⟩,⟨true,206263268412⟩⟩,
        ⟨⟨false,18345859696⟩,⟨false,18379059165⟩⟩, ⟨⟨true,1731331390⟩,⟨true,1726922711⟩⟩,
        ⟨⟨false,168985663⟩,⟨false,169545508⟩⟩, ⟨⟨true,17064435⟩,⟨true,16994588⟩⟩,
        ⟨⟨false,1743732⟩,⟨false,1752445⟩⟩, ⟨⟨true,182795⟩,⟨true,181631⟩⟩,
        ⟨⟨false,19099⟩,⟨false,19357⟩⟩, ⟨⟨true,2132⟩,⟨true,1975⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2529618984296⟩,⟨false,2530220930799⟩⟩,
        ⟨⟨true,207347348962⟩,⟨true,207129934992⟩⟩,
        ⟨⟨false,18430672840⟩,⟨false,18463949283⟩⟩, ⟨⟨true,1739876413⟩,⟨true,1735452812⟩⟩,
        ⟨⟨false,169860972⟩,⟨false,170423104⟩⟩, ⟨⟨true,17155953⟩,⟨true,17085788⟩⟩,
        ⟨⟨false,1753350⟩,⟨false,1762105⟩⟩, ⟨⟨true,183819⟩,⟨true,182653⟩⟩,
        ⟨⟨false,19205⟩,⟨false,19466⟩⟩, ⟨⟨true,2143⟩,⟨true,1988⟩⟩,
        ⟨⟨false,159⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2878087308618⟩,⟨false,2878722738799⟩⟩, [
        ⟨⟨false,2868821256421⟩,⟨false,2869464308850⟩⟩,
        ⟨⟨true,212245568111⟩,⟨true,212004462543⟩⟩,
        ⟨⟨false,18464988679⟩,⟨false,18499168720⟩⟩, ⟨⟨true,1734104144⟩,⟨true,1729660664⟩⟩,
        ⟨⟨false,169052231⟩,⟨false,169613305⟩⟩, ⟨⟨true,17066176⟩,⟨true,16996248⟩⟩,
        ⟨⟨false,1743755⟩,⟨false,1752516⟩⟩, ⟨⟨true,182827⟩,⟨true,181615⟩⟩,
        ⟨⟨false,19083⟩,⟨false,19389⟩⟩, ⟨⟨true,2164⟩,⟨true,1959⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2878087308618⟩,⟨false,2878722738799⟩⟩,
        ⟨⟨true,213113671899⟩,⟨true,212872505593⟩⟩,
        ⟨⟨false,18549835296⟩,⟨false,18584092555⟩⟩, ⟨⟨true,1742650019⟩,⟨true,1738191610⟩⟩,
        ⟨⟨false,169927562⟩,⟨false,170490923⟩⟩, ⟨⟨true,17157694⟩,⟨true,17087449⟩⟩,
        ⟨⟨false,1753373⟩,⟨false,1762176⟩⟩, ⟨⟨true,183851⟩,⟨true,182637⟩⟩,
        ⟨⟨false,19189⟩,⟨false,19498⟩⟩, ⟨⟨true,2175⟩,⟨true,1972⟩⟩,
        ⟨⟨false,143⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3096671916560⟩,⟨false,3097329187796⟩⟩, [
        ⟨⟨false,3087379943651⟩,⟨false,3088044963838⟩⟩,
        ⟨⟨true,209444546385⟩,⟨true,209188832755⟩⟩,
        ⟨⟨false,18516492728⟩,⟨false,18551081854⟩⟩, ⟨⟨true,1733022303⟩,⟨true,1728565749⟩⟩,
        ⟨⟨false,169076638⟩,⟨false,169638168⟩⟩, ⟨⟨true,17065616⟩,⟨true,16995633⟩⟩,
        ⟨⟨false,1743750⟩,⟨false,1752559⟩⟩, ⟨⟨true,182843⟩,⟨true,181583⟩⟩,
        ⟨⟨false,19067⟩,⟨false,19421⟩⟩, ⟨⟨true,2180⟩,⟨true,1927⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3096671916560⟩,⟨false,3097329187796⟩⟩,
        ⟨⟨true,210312104240⟩,⟨true,210056333221⟩⟩,
        ⟨⟨false,18601351635⟩,⟨false,18636018038⟩⟩, ⟨⟨true,1741567886⟩,⟨true,1737096402⟩⟩,
        ⟨⟨false,169951975⟩,⟨false,170515793⟩⟩, ⟨⟨true,17157134⟩,⟨true,17086834⟩⟩,
        ⟨⟨false,1753368⟩,⟨false,1762219⟩⟩, ⟨⟨true,183867⟩,⟨true,182605⟩⟩,
        ⟨⟨false,19173⟩,⟨false,19530⟩⟩, ⟨⟨true,2191⟩,⟨true,1940⟩⟩,
        ⟨⟨false,127⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3229753099099⟩,⟨false,3230434541719⟩⟩, [
        ⟨⟨false,3220336602307⟩,⟨false,3221026116538⟩⟩,
        ⟨⟨true,203812041725⟩,⟨true,203547100189⟩⟩,
        ⟨⟨false,18764731094⟩,⟨false,18800025216⟩⟩, ⟨⟨true,1721678234⟩,⟨true,1717173124⟩⟩,
        ⟨⟨false,169611924⟩,⟨false,170176713⟩⟩, ⟨⟨true,17039666⟩,⟨true,16969443⟩⟩,
        ⟨⟨false,1745018⟩,⟨false,1753884⟩⟩, ⟨⟨true,182801⟩,⟨true,181493⟩⟩,
        ⟨⟨false,19051⟩,⟨false,19453⟩⟩, ⟨⟨true,2196⟩,⟨true,1895⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3229753099099⟩,⟨false,3230434541719⟩⟩,
        ⟨⟨true,204673907949⟩,⟨true,204408917442⟩⟩,
        ⟨⟨false,18849858696⟩,⟨false,18885229941⟩⟩, ⟨⟨true,1730210794⟩,⟨true,1725690715⟩⟩,
        ⟨⟨false,170487910⟩,⟨false,171054990⟩⟩, ⟨⟨true,17131150⟩,⟨true,17060609⟩⟩,
        ⟨⟨false,1754639⟩,⟨false,1763546⟩⟩, ⟨⟨true,183825⟩,⟨true,182515⟩⟩,
        ⟨⟨false,19157⟩,⟨false,19562⟩⟩, ⟨⟨true,2207⟩,⟨true,1908⟩⟩,
        ⟨⟨false,111⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3308398095448⟩,⟨false,3309100355634⟩⟩, [
        ⟨⟨false,3298774278434⟩,⟨false,3299484920732⟩⟩,
        ⟨⟨true,198157373043⟩,⟨true,197886488802⟩⟩,
        ⟨⟨false,19178096842⟩,⟨false,19214166122⟩⟩, ⟨⟨true,1691042879⟩,⟨true,1686458161⟩⟩,
        ⟨⟨false,171912333⟩,⟨false,172485188⟩⟩, ⟨⟨true,16864774⟩,⟨true,16793723⟩⟩,
        ⟨⟨false,1758456⟩,⟨false,1767434⟩⟩, ⟨⟨true,181780⟩,⟨true,180416⟩⟩,
        ⟨⟨false,19110⟩,⟨false,19560⟩⟩, ⟨⟨true,2211⟩,⟨true,1862⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3308398095448⟩,⟨false,3309100355634⟩⟩,
        ⟨⟨true,199003875189⟩,⟨true,198732951125⟩⟩,
        ⟨⟨false,19264378349⟩,⟨false,19300524761⟩⟩, ⟨⟨true,1699487686⟩,⟨true,1694887936⟩⟩,
        ⟨⟨false,172795068⟩,⟨false,173370229⟩⟩, ⟨⟨true,16955733⟩,⟨true,16884363⟩⟩,
        ⟨⟨false,1768119⟩,⟨false,1777137⟩⟩, ⟨⟨true,182797⟩,⟨true,181436⟩⟩,
        ⟨⟨false,19216⟩,⟨false,19669⟩⟩, ⟨⟨true,2222⟩,⟨true,1875⟩⟩, ⟨⟨false,95⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3353509137869⟩,⟨false,3354227148349⟩⟩, [
        ⟨⟨false,3343649357295⟩,⟨false,3344375971893⟩⟩,
        ⟨⟨true,193580435351⟩,⟨true,193305684925⟩⟩,
        ⟨⟨false,19648187783⟩,⟨false,19684945319⟩⟩, ⟨⟨true,1642418567⟩,⟨true,1637735286⟩⟩,
        ⟨⟨false,176976949⟩,⟨false,177562752⟩⟩, ⟨⟨true,16333701⟩,⟨true,16260920⟩⟩,
        ⟨⟨false,1814499⟩,⟨false,1823727⟩⟩, ⟨⟨true,175847⟩,⟨true,174411⟩⟩,
        ⟨⟨false,19722⟩,⟨false,20223⟩⟩, ⟨⟨true,2165⟩,⟨true,1767⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3353509137869⟩,⟨false,3354227148349⟩⟩,
        ⟨⟨true,194402530713⟩,⟨true,194127747228⟩⟩,
        ⟨⟨false,19737011549⟩,⟨false,19773846853⟩⟩, ⟨⟨true,1650596751⟩,⟨true,1645898251⟩⟩,
        ⟨⟨false,177887829⟩,⟨false,178475973⟩⟩, ⟨⟨true,16421671⟩,⟨true,16348564⟩⟩,
        ⟨⟨false,1824481⟩,⟨false,1833750⟩⟩, ⟨⟨true,176830⟩,⟨true,175396⟩⟩,
        ⟨⟨false,19833⟩,⟨false,20334⟩⟩, ⟨⟨true,2175⟩,⟨true,1780⟩⟩, ⟨⟨false,80⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3179457582801⟩,⟨false,3180819677089⟩⟩, [
        ⟨⟨false,3161512995038⟩,⟨false,3162881329810⟩⟩,
        ⟨⟨true,335522072238⟩,⟨true,335161877968⟩⟩,
        ⟨⟨false,35747653083⟩,⟨false,35810601805⟩⟩, ⟨⟨true,3844689375⟩,⟨true,3835133498⟩⟩,
        ⟨⟨false,413759042⟩,⟨false,415110888⟩⟩, ⟨⟨true,45061420⟩,⟨true,44877927⟩⟩,
        ⟨⟨false,4892299⟩,⟨false,4916573⟩⟩, ⟨⟨true,539040⟩,⟨true,535861⟩⟩,
        ⟨⟨false,58941⟩,⟨false,59380⟩⟩, ⟨⟨true,6584⟩,⟨true,6498⟩⟩,
        ⟨⟨false,698⟩,⟨false,754⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3179457582801⟩,⟨false,3180819677089⟩⟩,
        ⟨⟨true,337448028130⟩,⟨true,337087096693⟩⟩,
        ⟨⟨false,35955364661⟩,⟨false,36018553482⟩⟩, ⟨⟨true,3867263720⟩,⟨true,3857663420⟩⟩,
        ⟨⟨false,416215190⟩,⟨false,417573990⟩⟩, ⟨⟨true,45331461⟩,⟨true,45146974⟩⟩,
        ⟨⟨false,4921903⟩,⟨false,4946313⟩⟩, ⟨⟨true,542328⟩,⟨true,539133⟩⟩,
        ⟨⟨false,59304⟩,⟨false,59748⟩⟩, ⟨⟨true,6623⟩,⟨true,6535⟩⟩,
        ⟨⟨false,701⟩,⟨false,758⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4836567799898⟩,⟨false,4838522068984⟩⟩, [
        ⟨⟨false,4813665728532⟩,⟨false,4815629498254⟩⟩,
        ⟨⟨true,462732842862⟩,⟨true,462213557304⟩⟩,
        ⟨⟨false,45632870360⟩,⟨false,45717800719⟩⟩, ⟨⟨true,4624852282⟩,⟨true,4612750290⟩⟩,
        ⟨⟨false,475558157⟩,⟨false,477182197⟩⟩, ⟨⟨true,50046990⟩,⟨true,49835637⟩⟩,
        ⟨⟨false,5293432⟩,⟨false,5320513⟩⟩, ⟨⟨true,572040⟩,⟨true,568558⟩⟩,
        ⟨⟨false,61611⟩,⟨false,62111⟩⟩, ⟨⟨true,6835⟩,⟨true,6695⟩⟩,
        ⟨⟨false,695⟩,⟨false,799⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4836567799898⟩,⟨false,4838522068984⟩⟩,
        ⟨⟨true,465048943408⟩,⟨true,464528764985⟩⟩,
        ⟨⟨false,45871576192⟩,⟨false,45956794032⟩⟩, ⟨⟨true,4649919945⟩,⟨true,4637766745⟩⟩,
        ⟨⟨false,478215509⟩,⟨false,479847306⟩⟩, ⟨⟨true,50333530⟩,⟨true,50121087⟩⟩,
        ⟨⟨false,5324383⟩,⟨false,5351608⟩⟩, ⟨⟨true,575439⟩,⟨true,571942⟩⟩,
        ⟨⟨false,61983⟩,⟨false,62490⟩⟩, ⟨⟨true,6876⟩,⟨true,6733⟩⟩,
        ⟨⟨false,698⟩,⟨false,803⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5671997864513⟩,⟨false,5674191938484⟩⟩, [
        ⟨⟨false,5648121645450⟩,⟨false,5650326388430⟩⟩,
        ⟨⟨true,502447849576⟩,⟨true,501859371456⟩⟩,
        ⟨⟨false,47575454006⟩,⟨false,47666944178⟩⟩, ⟨⟨true,4723132013⟩,⟨true,4710524012⟩⟩,
        ⟨⟨false,480592921⟩,⟨false,482252955⟩⟩, ⟨⟨true,50313727⟩,⟨true,50099886⟩⟩,
        ⟨⟨false,5307509⟩,⟨false,5334785⟩⟩, ⟨⟨true,572833⟩,⟨true,569297⟩⟩,
        ⟨⟨false,61631⟩,⟨false,62179⟩⟩, ⟨⟨true,6867⟩,⟨true,6679⟩⟩,
        ⟨⟨false,679⟩,⟨false,831⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5671997864513⟩,⟨false,5674191938484⟩⟩,
        ⟨⟨true,504813012508⟩,⟨true,504223609746⟩⟩,
        ⟨⟨false,47816684661⟩,⟨false,47908468958⟩⟩, ⟨⟨true,4748332835⟩,⟨true,4735672993⟩⟩,
        ⟨⟨false,483257341⟩,⟨false,484925181⟩⟩, ⟨⟨true,50600650⟩,⟨true,50385717⟩⟩,
        ⟨⟨false,5338479⟩,⟨false,5365901⟩⟩, ⟨⟨true,576234⟩,⟨true,572684⟩⟩,
        ⟨⟨false,62003⟩,⟨false,62558⟩⟩, ⟨⟨true,6908⟩,⟨true,6717⟩⟩,
        ⟨⟨false,682⟩,⟨false,835⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6079405404613⟩,⟨false,6081688078961⟩⟩, [
        ⟨⟨false,6055449265351⟩,⟨false,6057742781748⟩⟩,
        ⟨⟨true,509747508386⟩,⟨true,509129009456⟩⟩,
        ⟨⟨false,47734444762⟩,⟨false,47827239566⟩⟩, ⟨⟨true,4726997173⟩,⟨true,4714340627⟩⟩,
        ⟨⟨false,480689431⟩,⟨false,482351234⟩⟩, ⟨⟨true,50316331⟩,⟨true,50102392⟩⟩,
        ⟨⟨false,5307556⟩,⟨false,5334882⟩⟩, ⟨⟨true,572865⟩,⟨true,569281⟩⟩,
        ⟨⟨false,61615⟩,⟨false,62211⟩⟩, ⟨⟨true,6899⟩,⟨true,6663⟩⟩,
        ⟨⟨false,663⟩,⟨false,863⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6079405404613⟩,⟨false,6081688078961⟩⟩,
        ⟨⟨true,512114594743⟩,⟨true,511495165822⟩⟩,
        ⟨⟨false,47975723922⟩,⟨false,48068813248⟩⟩, ⟨⟨true,4752199286⟩,⟨true,4739490874⟩⟩,
        ⟨⟨false,483353884⟩,⟨false,485023495⟩⟩, ⟨⟨true,50603257⟩,⟨true,50388224⟩⟩,
        ⟨⟨false,5338526⟩,⟨false,5365998⟩⟩, ⟨⟨true,576266⟩,⟨true,572668⟩⟩,
        ⟨⟨false,61987⟩,⟨false,62590⟩⟩, ⟨⟨true,6940⟩,⟨true,6701⟩⟩,
        ⟨⟨false,666⟩,⟨false,867⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6271578186257⟩,⟨false,6273903864017⟩⟩, [
        ⟨⟨false,6247600998525⟩,⟨false,6249937624536⟩⟩,
        ⟨⟨true,507438111652⟩,⟨true,506806363484⟩⟩,
        ⟨⟨false,47776268400⟩,⟨false,47869387540⟩⟩, ⟨⟨true,4726124421⟩,⟨true,4713457764⟩⟩,
        ⟨⟨false,480709095⟩,⟨false,482371253⟩⟩, ⟨⟨true,50315885⟩,⟨true,50101894⟩⟩,
        ⟨⟨false,5307548⟩,⟨false,5334922⟩⟩, ⟨⟨true,572882⟩,⟨true,569250⟩⟩,
        ⟨⟨false,61599⟩,⟨false,62243⟩⟩, ⟨⟨true,6916⟩,⟨true,6632⟩⟩,
        ⟨⟨false,647⟩,⟨false,895⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6271578186257⟩,⟨false,6273903864017⟩⟩,
        ⟨⟨true,509804757787⟩,⟨true,509172082155⟩⟩,
        ⟨⟨false,48017557475⟩,⟨false,48110971149⟩⟩, ⟨⟨true,4751326303⟩,⟨true,4738607774⟩⟩,
        ⟨⟨false,483373554⟩,⟨false,485043521⟩⟩, ⟨⟨true,50602811⟩,⟨true,50387725⟩⟩,
        ⟨⟨false,5338518⟩,⟨false,5366038⟩⟩, ⟨⟨true,576283⟩,⟨true,572637⟩⟩,
        ⟨⟨false,61971⟩,⟨false,62622⟩⟩, ⟨⟨true,6957⟩,⟨true,6670⟩⟩,
        ⟨⟨false,650⟩,⟨false,899⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6359256797088⟩,⟨false,6361611232540⟩⟩, [
        ⟨⟨false,6335198002394⟩,⟨false,6337563599068⟩⟩,
        ⟨⟨true,503739434874⟩,⟨true,503101653125⟩⟩,
        ⟨⟨false,47938945339⟩,⟨false,48032536209⟩⟩, ⟨⟨true,4718690033⟩,⟨true,4705993422⟩⟩,
        ⟨⟨false,481060642⟩,⟨false,482724803⟩⟩, ⟨⟨true,50298771⟩,⟨true,50084623⟩⟩,
        ⟨⟨false,5308379⟩,⟨false,5335810⟩⟩, ⟨⟨true,572863⟩,⟨true,569182⟩⟩,
        ⟨⟨false,61583⟩,⟨false,62275⟩⟩, ⟨⟨true,6932⟩,⟨true,6600⟩⟩,
        ⟨⟨false,631⟩,⟨false,927⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6359256797088⟩,⟨false,6361611232540⟩⟩,
        ⟨⟨true,506102351937⟩,⟨true,505463647220⟩⟩,
        ⟨⟨false,48180410838⟩,⟨false,48274296156⟩⟩, ⟨⟨true,4743883317⟩,⟨true,4731134829⟩⟩,
        ⟨⟨false,483725529⟩,⟨false,485397503⟩⟩, ⟨⟨true,50585676⟩,⟨true,50370434⟩⟩,
        ⟨⟨false,5339350⟩,⟨false,5366927⟩⟩, ⟨⟨true,576263⟩,⟨true,572569⟩⟩,
        ⟨⟨false,61955⟩,⟨false,62654⟩⟩, ⟨⟨true,6973⟩,⟨true,6638⟩⟩,
        ⟨⟨false,634⟩,⟨false,931⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6397951824423⟩,⟨false,6400323058195⟩⟩, [
        ⟨⟨false,6373789317482⟩,⟨false,6376171859654⟩⟩,
        ⟨⟨true,500934231359⟩,⟨true,500293584145⟩⟩,
        ⟨⟨false,48145734957⟩,⟨false,48239713797⟩⟩, ⟨⟨true,4703229772⟩,⟨true,4690492494⟩⟩,
        ⟨⟨false,482232488⟩,⟨false,483900564⟩⟩, ⟨⟨true,50208795⟩,⟨true,49994231⟩⟩,
        ⟨⟨false,5315353⟩,⟨false,5342864⟩⟩, ⟨⟨true,572335⟩,⟨true,568603⟩⟩,
        ⟨⟨false,61602⟩,⟨false,62342⟩⟩, ⟨⟨true,6948⟩,⟨true,6568⟩⟩,
        ⟨⟨false,615⟩,⟨false,959⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6397951824423⟩,⟨false,6400323058195⟩⟩,
        ⟨⟨true,503289394727⟩,⟨true,502647828781⟩⟩,
        ⟨⟨false,48387788178⟩,⟨false,48482061585⟩⟩, ⟨⟨true,4728377913⟩,⟨true,4715588723⟩⟩,
        ⟨⟨false,484900887⟩,⟨false,486576775⟩⟩, ⟨⟨true,50495424⟩,⟨true,50279767⟩⟩,
        ⟨⟨false,5346349⟩,⟨false,5374003⟩⟩, ⟨⟨true,575732⟩,⟨true,571988⟩⟩,
        ⟨⟨false,61974⟩,⟨false,62721⟩⟩, ⟨⟨true,6989⟩,⟨true,6606⟩⟩,
        ⟨⟨false,618⟩,⟨false,963⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6414470539577⟩,⟨false,6416850729318⟩⟩, [
        ⟨⟨false,6390219224619⟩,⟨false,6392610794803⟩⟩,
        ⟨⟨true,499235278765⟩,⟨true,498593055689⟩⟩,
        ⟨⟨false,48322659553⟩,⟨false,48416894064⟩⟩, ⟨⟨true,4684673856⟩,⟨true,4671898699⟩⟩,
        ⟨⟨false,484192579⟩,⟨false,485865744⟩⟩, ⟨⟨true,50000295⟩,⟨true,49785060⟩⟩,
        ⟨⟨false,5337666⟩,⟨false,5365301⟩⟩, ⟨⟨true,569948⟩,⟨true,566162⟩⟩,
        ⟨⟨false,61838⟩,⟨false,62629⟩⟩, ⟨⟨true,6944⟩,⟨true,6516⟩⟩,
        ⟨⟨false,599⟩,⟨false,991⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6414470539577⟩,⟨false,6416850729318⟩⟩,
        ⟨⟨true,501581127037⟩,⟨true,500937988259⟩⟩,
        ⟨⟨false,48565696705⟩,⟨false,48660226159⟩⟩, ⟨⟨true,4709717320⟩,⟨true,4696890165⟩⟩,
        ⟨⟨false,486872193⟩,⟨false,488553184⟩⟩, ⟨⟨true,50285715⟩,⟨true,50069384⟩⟩,
        ⟨⟨false,5368792⟩,⟨false,5396573⟩⟩, ⟨⟨true,573332⟩,⟨true,569532⟩⟩,
        ⟨⟨false,62212⟩,⟨false,63008⟩⟩, ⟨⟨true,6985⟩,⟨true,6554⟩⟩,
        ⟨⟨false,602⟩,⟨false,995⟩⟩, ⟨⟨true,267⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,592044722649⟩,⟨false,602616949839⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,592044722649⟩,⟨false,602616949839⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z80B0
