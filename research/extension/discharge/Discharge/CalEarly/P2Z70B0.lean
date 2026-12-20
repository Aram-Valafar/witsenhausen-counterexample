import Discharge.CalEarly.P2Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z70B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z70D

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

private def midA : Iv := ⟨⟨false,14828031934342⟩,⟨false,14830110879946⟩⟩
private def halfA : Iv := ⟨⟨false,3799821722156⟩,⟨false,3799869613238⟩⟩
private def midB : Iv := ⟨⟨false,22641604105077⟩,⟨false,22643799022334⟩⟩
private def halfB : Iv := ⟨⟨false,4013750448574⟩,⟨false,4013818529155⟩⟩
private def midDiff : Iv := ⟨⟨true,7813688142388⟩,⟨true,7813572170732⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891720177381⟩,⟨true,3891658130251⟩⟩,
    ⟨⟨false,129432588896⟩,⟨false,129433017617⟩⟩, ⟨⟨false,825129383⟩,⟨false,825227413⟩⟩,
    ⟨⟨true,15650115⟩,⟨true,15649089⟩⟩, ⟨⟨true,777760⟩,⟨true,777691⟩⟩,
    ⟨⟨false,14877⟩,⟨false,14883⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891659159516⟩,⟨false,3891719180571⟩⟩,
    ⟨⟨false,132028330269⟩,⟨false,132029324995⟩⟩, ⟨⟨false,1177818140⟩,⟨false,1177915967⟩⟩,
    ⟨⟨true,13615686⟩,⟨true,13615550⟩⟩, ⟨⟨true,1045982⟩,⟨true,1045883⟩⟩,
    ⟨⟨false,10909⟩,⟨false,10913⟩⟩, ⟨⟨false,1358⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1174773554886⟩,⟨false,1175108143280⟩⟩, [
        ⟨⟨false,1168464560416⟩,⟨false,1168803117602⟩⟩,
        ⟨⟨true,120916436199⟩,⟨true,120806903493⟩⟩,
        ⟨⟨false,12569407476⟩,⟨false,12589116198⟩⟩, ⟨⟨true,1318838360⟩,⟨true,1315846556⟩⟩,
        ⟨⟨false,138569487⟩,⟨false,138988525⟩⟩, ⟨⟨true,14731582⟩,⟨true,14675508⟩⟩,
        ⟨⟨false,1562648⟩,⟨false,1569957⟩⟩, ⟨⟨true,168190⟩,⟨true,167230⟩⟩,
        ⟨⟨false,17970⟩,⟨false,18122⟩⟩, ⟨⟨true,1977⟩,⟨true,1922⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1174773554886⟩,⟨false,1175108143280⟩⟩,
        ⟨⟨true,121576975425⟩,⟨true,121467389032⟩⟩,
        ⟨⟨false,12638964100⟩,⟨false,12658730808⟩⟩, ⟨⟨true,1326217126⟩,⟨true,1323213331⟩⟩,
        ⟨⟨false,139353933⟩,⟨false,139774901⟩⟩, ⟨⟨true,14815825⟩,⟨true,14759466⟩⟩,
        ⟨⟨false,1571670⟩,⟨false,1579028⟩⟩, ⟨⟨true,169169⟩,⟨true,168209⟩⟩,
        ⟨⟨false,18077⟩,⟨false,18225⟩⟩, ⟨⟨true,1992⟩,⟨true,1932⟩⟩,
        ⟨⟨false,187⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1981728431168⟩,⟨false,1982241485500⟩⟩, [
        ⟨⟨false,1973145024696⟩,⟨false,1973664306694⟩⟩,
        ⟨⟨true,181022856617⟩,⟨true,180848105119⟩⟩,
        ⟨⟨false,17104659933⟩,⟨false,17133565694⟩⟩, ⟨⟨true,1666477891⟩,⟨true,1662429576⟩⟩,
        ⟨⟨false,165345556⟩,⟨false,165875672⟩⟩, ⟨⟨true,16832365⟩,⟨true,16765132⟩⟩,
        ⟨⟨false,1727229⟩,⟨false,1735648⟩⟩, ⟨⟨true,181384⟩,⟨true,180290⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19202⟩⟩, ⟨⟨true,2086⟩,⟨true,1982⟩⟩,
        ⟨⟨false,171⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1981728431168⟩,⟨false,1982241485500⟩⟩,
        ⟨⟨true,181857217330⟩,⟨true,181682404549⟩⟩,
        ⟨⟨false,17187645271⟩,⟨false,17216624496⟩⟩, ⟨⟨true,1674907124⟩,⟨true,1670844367⟩⟩,
        ⟨⟨false,166212556⟩,⟨false,166744892⟩⟩, ⟨⟨true,16923200⟩,⟨true,16855648⟩⟩,
        ⟨⟨false,1736774⟩,⟨false,1745252⟩⟩, ⟨⟨true,182405⟩,⟨true,181307⟩⟩,
        ⟨⟨false,19105⟩,⟨false,19308⟩⟩, ⟨⟨true,2101⟩,⟨true,1992⟩⟩,
        ⟨⟨false,173⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2519760999902⟩,⟨false,2520359116116⟩⟩, [
        ⟨⟨false,2510597357792⟩,⟨false,2511202666600⟩⟩,
        ⟨⟨true,205591694097⟩,⟨true,205378145852⟩⟩,
        ⟨⟨false,18261625327⟩,⟨false,18294210124⟩⟩, ⟨⟨true,1722926311⟩,⟨true,1718600329⟩⟩,
        ⟨⟨false,168141139⟩,⟨false,168690495⟩⟩, ⟨⟨true,16975724⟩,⟨true,16907187⟩⟩,
        ⟨⟨false,1734558⟩,⟨false,1743095⟩⟩, ⟨⟨true,181798⟩,⟨true,180653⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19250⟩⟩, ⟨⟨true,2118⟩,⟨true,1966⟩⟩,
        ⟨⟨false,155⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2519760999902⟩,⟨false,2520359116116⟩⟩,
        ⟨⟨true,206454229958⟩,⟨true,206240615324⟩⟩,
        ⟨⟨false,18346012673⟩,⟨false,18378673959⟩⟩, ⟨⟨true,1731427100⟩,⟨true,1727086368⟩⟩,
        ⟨⟨false,169011823⟩,⟨false,169563424⟩⟩, ⟨⟨true,17066757⟩,⟨true,16997894⟩⟩,
        ⟨⟨false,1744112⟩,⟨false,1752708⟩⟩, ⟨⟨true,182819⟩,⟨true,181670⟩⟩,
        ⟨⟨false,19105⟩,⟨false,19356⟩⟩, ⟨⟨true,2133⟩,⟨true,1976⟩⟩,
        ⟨⟨false,157⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2867963647552⟩,⟨false,2868595060893⟩⟩, [
        ⟨⟨false,2858740179623⟩,⟨false,2859378963904⟩⟩,
        ⟨⟨true,211349919391⟩,⟨true,211113031199⟩⟩,
        ⟨⟨false,18380598582⟩,⟨false,18414149972⟩⟩, ⟨⟨true,1725694589⟩,⟨true,1721334260⟩⟩,
        ⟨⟨false,168207599⟩,⟨false,168758172⟩⟩, ⟨⟨true,16977461⟩,⟨true,16908844⟩⟩,
        ⟨⟨false,1734581⟩,⟨false,1743166⟩⟩, ⟨⟨true,181830⟩,⟨true,180637⟩⟩,
        ⟨⟨false,18979⟩,⟨false,19282⟩⟩, ⟨⟨true,2150⟩,⟨true,1950⟩⟩,
        ⟨⟨false,139⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2867963647552⟩,⟨false,2868595060893⟩⟩,
        ⟨⟨true,212213832443⟩,⟨true,211976874990⟩⟩,
        ⟨⟨false,18465019338⟩,⟨false,18498647471⟩⟩, ⟨⟨true,1734196231⟩,⟨true,1729821140⟩⟩,
        ⟨⟨false,169078305⟩,⟨false,169631123⟩⟩, ⟨⟨true,17068495⟩,⟨true,16999551⟩⟩,
        ⟨⟨false,1744135⟩,⟨false,1752779⟩⟩, ⟨⟨true,182851⟩,⟨true,181654⟩⟩,
        ⟨⟨false,19089⟩,⟨false,19388⟩⟩, ⟨⟨true,2165⟩,⟨true,1960⟩⟩,
        ⟨⟨false,141⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3086692186787⟩,⟨false,3087345351814⟩⟩, [
        ⟨⟨false,3077442771302⟩,⟨false,3078103430981⟩⟩,
        ⟨⟨true,208546004913⟩,⟨true,208294742155⟩⟩,
        ⟨⟨false,18432162137⟩,⟨false,18466116947⟩⟩, ⟨⟨true,1724611410⟩,⟨true,1720238160⟩⟩,
        ⟨⟨false,168232037⟩,⟨false,168783061⟩⟩, ⟨⟨true,16976901⟩,⟨true,16908229⟩⟩,
        ⟨⟨false,1734576⟩,⟨false,1743209⟩⟩, ⟨⟨true,181846⟩,⟨true,180605⟩⟩,
        ⟨⟨false,18963⟩,⟨false,19314⟩⟩, ⟨⟨true,2166⟩,⟨true,1918⟩⟩,
        ⟨⟨false,123⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3086692186787⟩,⟨false,3087345351814⟩⟩,
        ⟨⟨true,209409371416⟩,⟨true,209158042720⟩⟩,
        ⟨⟨false,18516595197⟩,⟨false,18550626808⟩⟩, ⟨⟨true,1733112762⟩,⟨true,1728724746⟩⟩,
        ⟨⟨false,169102751⟩,⟨false,169656019⟩⟩, ⟨⟨true,17067935⟩,⟨true,16998936⟩⟩,
        ⟨⟨false,1744130⟩,⟨false,1752822⟩⟩, ⟨⟨true,182867⟩,⟨true,181622⟩⟩,
        ⟨⟨false,19073⟩,⟨false,19420⟩⟩, ⟨⟨true,2181⟩,⟨true,1928⟩⟩,
        ⟨⟨false,125⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3220052367772⟩,⟨false,3220729678226⟩⟩, [
        ⟨⟨false,3210678160097⟩,⟨false,3211363282311⟩⟩,
        ⟨⟨true,202901363715⟩,⟨true,202641000786⟩⟩,
        ⟨⟨false,18680947851⟩,⟨false,18715596691⟩⟩, ⟨⟨true,1713241893⟩,⟨true,1708820781⟩⟩,
        ⟨⟨false,168768540⟩,⟨false,169322781⟩⟩, ⟨⟨true,16950890⟩,⟨true,16881979⟩⟩,
        ⟨⟨false,1735848⟩,⟨false,1744536⟩⟩, ⟨⟨true,181804⟩,⟨true,180515⟩⟩,
        ⟨⟨false,18947⟩,⟨false,19346⟩⟩, ⟨⟨true,2182⟩,⟨true,1886⟩⟩,
        ⟨⟨false,107⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3220052367772⟩,⟨false,3220729678226⟩⟩,
        ⟨⟨true,203759026080⟩,⟨true,203498605530⟩⟩,
        ⟨⟨false,18765650200⟩,⟨false,18800375694⟩⟩, ⟨⟨true,1721730190⟩,⟨true,1717294277⟩⟩,
        ⟨⟨false,169639903⟩,⟨false,170196390⟩⟩, ⟨⟨true,17041890⟩,⟨true,16972654⟩⟩,
        ⟨⟨false,1745402⟩,⟨false,1754151⟩⟩, ⟨⟨true,182825⟩,⟨true,181532⟩⟩,
        ⟨⟨false,19057⟩,⟨false,19452⟩⟩, ⟨⟨true,2197⟩,⟨true,1896⟩⟩,
        ⟨⟨false,109⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3298976676799⟩,⟨false,3299674825263⟩⟩, [
        ⟨⟨false,3289394420904⟩,⟨false,3290100686518⟩⟩,
        ⟨⟨true,197226636513⟩,⟨true,196960396412⟩⟩,
        ⟨⟨false,19095777623⟩,⟨false,19131191759⟩⟩, ⟨⟨true,1682498283⟩,⟨true,1677998659⟩⟩,
        ⟨⟨false,171077052⟩,⟨false,171639252⟩⟩, ⟨⟨true,16775384⟩,⟨true,16705655⟩⟩,
        ⟨⟨false,1749334⟩,⟨false,1758132⟩⟩, ⟨⟨true,180776⟩,⟨true,179434⟩⟩,
        ⟨⟨false,19006⟩,⟨false,19453⟩⟩, ⟨⟨true,2197⟩,⟨true,1853⟩⟩, ⟨⟨false,91⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3298976676799⟩,⟨false,3299674825263⟩⟩,
        ⟨⟨true,198068880960⟩,⟨true,197802592207⟩⟩,
        ⟨⟨false,19181637906⟩,⟨false,19217128704⟩⟩, ⟨⟨true,1690898522⟩,⟨true,1686384035⟩⟩,
        ⟨⟨false,171955188⟩,⟨false,172519651⟩⟩, ⟨⟨true,16865857⟩,⟨true,16795801⟩⟩,
        ⟨⟨false,1758927⟩,⟨false,1767787⟩⟩, ⟨⟨true,181796⟩,⟨true,180447⟩⟩,
        ⟨⟨false,19116⟩,⟨false,19559⟩⟩, ⟨⟨true,2212⟩,⟨true,1863⟩⟩, ⟨⟨false,93⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3344314351203⟩,⟨false,3345028293557⟩⟩, [
        ⟨⟨false,3334494967842⟩,⟨false,3335217245491⟩⟩,
        ⟨⟨true,192626863090⟩,⟨true,192356787552⟩⟩,
        ⟨⟨false,19568197459⟩,⟨false,19604293053⟩⟩, ⟨⟨true,1633634830⟩,⟨true,1629037735⟩⟩,
        ⟨⟨false,176166388⟩,⟨false,176741381⟩⟩, ⟨⟨true,16241742⟩,⟨true,16170302⟩⟩,
        ⟨⟨false,1805647⟩,⟨false,1814690⟩⟩, ⟨⟨true,174816⟩,⟨true,173401⟩⟩,
        ⟨⟨false,19622⟩,⟨false,20118⟩⟩, ⟨⟨true,2150⟩,⟨true,1758⟩⟩, ⟨⟨false,76⟩,⟨false,464⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3344314351203⟩,⟨false,3345028293557⟩⟩,
        ⟨⟨true,193444581244⟩,⟨true,193174463600⟩⟩,
        ⟨⟨false,19656612354⟩,⟨false,19692785250⟩⟩, ⟨⟨true,1641767162⟩,⟨true,1637155015⟩⟩,
        ⟨⟨false,177072802⟩,⟨false,177650099⟩⟩, ⟨⟨true,16329210⟩,⟨true,16257436⟩⟩,
        ⟨⟨false,1815561⟩,⟨false,1824668⟩⟩, ⟨⟨true,175803⟩,⟨true,174379⟩⟩,
        ⟨⟨false,19733⟩,⟨false,20228⟩⟩, ⟨⟨true,2165⟩,⟨true,1768⟩⟩, ⟨⟨false,78⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3160619557285⟩,⟨false,3161970332053⟩⟩, [
        ⟨⟨false,3142787629263⟩,⟨false,3144144603291⟩⟩,
        ⟨⟨true,333474666467⟩,⟨true,333117391287⟩⟩,
        ⟨⟨false,35523318471⟩,⟨false,35585755347⟩⟩, ⟨⟨true,3819877176⟩,⟨true,3810399695⟩⟩,
        ⟨⟨false,411019477⟩,⟨false,412360110⟩⟩, ⟨⟨true,44755104⟩,⟨true,44573159⟩⟩,
        ⟨⟨false,4858255⟩,⟨false,4882321⟩⟩, ⟨⟨true,535198⟩,⟨true,532039⟩⟩,
        ⟨⟨false,58512⟩,⟨false,58950⟩⟩, ⟨⟨true,6533⟩,⟨true,6447⟩⟩,
        ⟨⟨false,691⟩,⟨false,748⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3160619557285⟩,⟨false,3161970332053⟩⟩,
        ⟨⟨true,335388194265⟩,⟨true,335030188570⟩⟩,
        ⟨⟨false,35729654200⟩,⟨false,35792329148⟩⟩, ⟨⟨true,3842298078⟩,⟨true,3832776554⟩⟩,
        ⟨⟨false,413458531⟩,⟨false,414806052⟩⟩, ⟨⟨true,45023227⟩,⟨true,44840284⟩⟩,
        ⟨⟨false,4887640⟩,⟨false,4911843⟩⟩, ⟨⟨true,538461⟩,⟨true,535288⟩⟩,
        ⟨⟨false,58874⟩,⟨false,59310⟩⟩, ⟨⟨true,6576⟩,⟨true,6487⟩⟩,
        ⟨⟨false,698⟩,⟨false,752⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4810615079059⟩,⟨false,4812553863925⟩⟩, [
        ⟨⟨false,4787848972028⟩,⟨false,4789797198316⟩⟩,
        ⟨⟨true,460113074866⟩,⟨true,459597743424⟩⟩,
        ⟨⟨false,45362094990⟩,⟨false,45446370529⟩⟩, ⟨⟨true,4596216575⟩,⟨true,4584209723⟩⟩,
        ⟨⟨false,472504104⟩,⟨false,474115115⟩⟩, ⟨⟨true,49714317⟩,⟨true,49504700⟩⟩,
        ⟨⟨false,5257197⟩,⟨false,5284051⟩⟩, ⟨⟨true,568012⟩,⟨true,564549⟩⟩,
        ⟨⟨false,61164⟩,⟨false,61666⟩⟩, ⟨⟨true,6781⟩,⟨true,6643⟩⟩,
        ⟨⟨false,687⟩,⟨false,793⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4810615079059⟩,⟨false,4812553863925⟩⟩,
        ⟨⟨true,462414835899⟩,⟨true,461898619373⟩⟩,
        ⟨⟨false,45599267163⟩,⟨false,45683827824⟩⟩, ⟨⟨true,4621117623⟩,⟨true,4609059983⟩⟩,
        ⟨⟨false,475143262⟩,⟨false,476761959⟩⟩, ⟨⟨true,49998846⟩,⟨true,49788135⟩⟩,
        ⟨⟨false,5287921⟩,⟨false,5314919⟩⟩, ⟨⟨true,571387⟩,⟨true,567911⟩⟩,
        ⟨⟨false,61534⟩,⟨false,62036⟩⟩, ⟨⟨true,6825⟩,⟨true,6683⟩⟩,
        ⟨⟨false,695⟩,⟨false,797⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5643842262445⟩,⟨false,5646019437192⟩⟩, [
        ⟨⟨false,5620105070573⟩,⟨false,5622292850076⟩⟩,
        ⟨⟨true,499713013112⟩,⟨true,499128822244⟩⟩,
        ⟨⟨false,47298578276⟩,⟨false,47389382089⟩⟩, ⟨⟨true,4694163861⟩,⟨true,4681653473⟩⟩,
        ⟨⟨false,477520756⟩,⟨false,479167575⟩⟩, ⟨⟨true,49980029⟩,⟨true,49767942⟩⟩,
        ⟨⟨false,5271217⟩,⟨false,5298265⟩⟩, ⟨⟨true,568804⟩,⟨true,565287⟩⟩,
        ⟨⟨false,61184⟩,⟨false,61734⟩⟩, ⟨⟨true,6813⟩,⟨true,6627⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5643842262445⟩,⟨false,5646019437192⟩⟩,
        ⟨⟨true,502063670731⟩,⟨true,501478563142⟩⟩,
        ⟨⟨false,47538266179⟩,⟨false,47629361724⟩⟩, ⟨⟨true,4719197557⟩,⟨true,4706635754⟩⟩,
        ⟨⟨false,480166952⟩,⟨false,481821511⟩⟩, ⟨⟨true,50264947⟩,⟨true,50051760⟩⟩,
        ⟨⟨false,5301961⟩,⟨false,5329154⟩⟩, ⟨⟨true,572179⟩,⟨true,568649⟩⟩,
        ⟨⟨false,61554⟩,⟨false,62104⟩⟩, ⟨⟨true,6857⟩,⟨true,6667⟩⟩,
        ⟨⟨false,679⟩,⟨false,829⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6050860742902⟩,⟨false,6053126068533⟩⟩, [
        ⟨⟨false,6027043770807⟩,⟨false,6029319873574⟩⟩,
        ⟨⟨true,507002256462⟩,⟨true,506388134912⟩⟩,
        ⟨⟨false,47457291751⟩,⟨false,47549396257⟩⟩, ⟨⟨true,4698021177⟩,⟨true,4685462389⟩⟩,
        ⟨⟨false,477617046⟩,⟨false,479265631⟩⟩, ⟨⟨true,49982628⟩,⟨true,49770443⟩⟩,
        ⟨⟨false,5271264⟩,⟨false,5298361⟩⟩, ⟨⟨true,568836⟩,⟨true,565271⟩⟩,
        ⟨⟨false,61168⟩,⟨false,61766⟩⟩, ⟨⟨true,6845⟩,⟨true,6611⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6050860742902⟩,⟨false,6053126068533⟩⟩,
        ⟨⟨true,509354833610⟩,⟨true,508739790008⟩⟩,
        ⟨⟨false,47697028054⟩,⟨false,47789424681⟩⟩, ⟨⟨true,4723056156⟩,⟨true,4710445937⟩⟩,
        ⟨⟨false,480263276⟩,⟨false,481919603⟩⟩, ⟨⟨true,50267547⟩,⟨true,50054261⟩⟩,
        ⟨⟨false,5302008⟩,⟨false,5329250⟩⟩, ⟨⟨true,572211⟩,⟨true,568633⟩⟩,
        ⟨⟨false,61538⟩,⟨false,62136⟩⟩, ⟨⟨true,6889⟩,⟨true,6651⟩⟩,
        ⟨⟨false,663⟩,⟨false,861⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6243178094026⟩,⟨false,6245486280012⟩⟩, [
        ⟨⟨false,6219340049821⟩,⟨false,6221659118982⟩⟩,
        ⟨⟨true,504690346864⟩,⟨true,504062990184⟩⟩,
        ⟨⟨false,47499162894⟩,⟨false,47591591595⟩⟩, ⟨⟨true,4697147437⟩,⟨true,4684578540⟩⟩,
        ⟨⟨false,477636730⟩,⟨false,479285672⟩⟩, ⟨⟨true,49982182⟩,⟨true,49769944⟩⟩,
        ⟨⟨false,5271256⟩,⟨false,5298401⟩⟩, ⟨⟨true,568853⟩,⟨true,565240⟩⟩,
        ⟨⟨false,61152⟩,⟨false,61798⟩⟩, ⟨⟨true,6862⟩,⟨true,6580⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6243178094026⟩,⟨false,6245486280012⟩⟩,
        ⟨⟨true,507042483292⟩,⟨true,506414207093⟩⟩,
        ⟨⟨false,47738909128⟩,⟨false,47831629954⟩⟩, ⟨⟨true,4722182180⟩,⟨true,4709561849⟩⟩,
        ⟨⟨false,480282967⟩,⟨false,481939650⟩⟩, ⟨⟨true,50267101⟩,⟨true,50053762⟩⟩,
        ⟨⟨false,5302000⟩,⟨false,5329290⟩⟩, ⟨⟨true,572228⟩,⟨true,568602⟩⟩,
        ⟨⟨false,61522⟩,⟨false,62168⟩⟩, ⟨⟨true,6906⟩,⟨true,6620⟩⟩,
        ⟨⟨false,647⟩,⟨false,893⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6331074594471⟩,⟨false,6333411516639⟩⟩, [
        ⟨⟨false,6307154744664⟩,⟨false,6309502763093⟩⟩,
        ⟨⟨true,500982552642⟩,⟨true,500349156588⟩⟩,
        ⟨⟨false,47662236656⟩,⟨false,47755137364⟩⟩, ⟨⟨true,4689695183⟩,⟨true,4677096314⟩⟩,
        ⟨⟨false,477989102⟩,⟨false,479640052⟩⟩, ⟨⟨true,49965033⟩,⟨true,49752634⟩⟩,
        ⟨⟨false,5272089⟩,⟨false,5299290⟩⟩, ⟨⟨true,568834⟩,⟨true,565172⟩⟩,
        ⟨⟨false,61136⟩,⟨false,61830⟩⟩, ⟨⟨true,6878⟩,⟨true,6548⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6331074594471⟩,⟨false,6333411516639⟩⟩,
        ⟨⟨true,503330951050⟩,⟨true,502696639982⟩⟩,
        ⟨⟨false,47902159729⟩,⟨false,47995352470⟩⟩, ⟨⟨true,4714721314⟩,⟨true,4702070995⟩⟩,
        ⟨⟨false,480635769⟩,⟨false,482294461⟩⟩, ⟨⟨true,50249927⟩,⟨true,50036428⟩⟩,
        ⟨⟨false,5302835⟩,⟨false,5330179⟩⟩, ⟨⟨true,572208⟩,⟨true,568534⟩⟩,
        ⟨⟨false,61506⟩,⟨false,62200⟩⟩, ⟨⟨true,6922⟩,⟨true,6588⟩⟩,
        ⟨⟨false,631⟩,⟨false,925⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6369933824589⟩,⟨false,6372287569462⟩⟩, [
        ⟨⟨false,6345909840349⟩,⟨false,6348274829017⟩⟩,
        ⟨⟨true,498165682594⟩,⟨true,497529413476⟩⟩,
        ⟨⟨false,47869868657⟩,⟨false,47963158321⟩⟩, ⟨⟨true,4674173284⟩,⟨true,4661533657⟩⟩,
        ⟨⟨false,479165515⟩,⟨false,480820386⟩⟩, ⟨⟨true,49874713⟩,⟨true,49661900⟩⟩,
        ⟨⟨false,5279093⟩,⟨false,5306371⟩⟩, ⟨⟨true,568303⟩,⟨true,564591⟩⟩,
        ⟨⟨false,61155⟩,⟨false,61897⟩⟩, ⟨⟨true,6894⟩,⟨true,6516⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6369933824589⟩,⟨false,6372287569462⟩⟩,
        ⟨⟨true,500506296420⟩,⟨true,499869116531⟩⟩,
        ⟨⟨false,48110381737⟩,⟨false,48203963552⟩⟩, ⟨⟨true,4699154099⟩,⟨true,4686462990⟩⟩,
        ⟨⟨false,481815708⟩,⟨false,483478325⟩⟩, ⟨⟨true,50159335⟩,⟨true,49945416⟩⟩,
        ⟨⟨false,5309859⟩,⟨false,5337285⟩⟩, ⟨⟨true,571677⟩,⟨true,567951⟩⟩,
        ⟨⟨false,61525⟩,⟨false,62268⟩⟩, ⟨⟨true,6938⟩,⟨true,6556⟩⟩,
        ⟨⟨false,615⟩,⟨false,957⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6386552109019⟩,⟨false,6388914841265⟩⟩, [
        ⟨⟨false,6362438802100⟩,⟨false,6364812850492⟩⟩,
        ⟨⟨true,496456683514⟩,⟨true,495818832516⟩⟩,
        ⟨⟨false,48047818958⟩,⟨false,48141365437⟩⟩, ⟨⟨true,4655511938⟩,⟨true,4642834279⟩⟩,
        ⟨⟨false,481136516⟩,⟨false,482796496⟩⟩, ⟨⟨true,49665076⟩,⟨true,49451586⟩⟩,
        ⟨⟨false,5301523⟩,⟨false,5328927⟩⟩, ⟨⟨true,565905⟩,⟨true,562136⟩⟩,
        ⟨⟨false,61393⟩,⟨false,62184⟩⟩, ⟨⟨true,6890⟩,⟨true,6464⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6386552109019⟩,⟨false,6388914841265⟩⟩,
        ⟨⟨true,498787929341⟩,⟨true,498149170620⟩⟩,
        ⟨⟨false,48289321442⟩,⟨false,48383160454⟩⟩, ⟨⟨true,4680387506⟩,⟨true,4667658277⟩⟩,
        ⟨⟨false,483797983⟩,⟨false,485465720⟩⟩, ⟨⟨true,49948482⟩,⟨true,49733888⟩⟩,
        ⟨⟨false,5332424⟩,⟨false,5359973⟩⟩, ⟨⟨true,569264⟩,⟨true,565482⟩⟩,
        ⟨⟨false,61764⟩,⟨false,62559⟩⟩, ⟨⟨true,6934⟩,⟨true,6504⟩⟩,
        ⟨⟨false,599⟩,⟨false,989⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,380600178846⟩,⟨false,391172406036⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,380600178846⟩,⟨false,391172406036⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z70B0
