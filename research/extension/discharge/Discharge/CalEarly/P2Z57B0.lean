import Discharge.CalEarly.P2Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z57B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z57D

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

private def midA : Iv := ⟨⟨false,14773988433650⟩,⟨false,14776066706656⟩⟩
private def halfA : Iv := ⟨⟨false,3798578715310⟩,⟨false,3798626446589⟩⟩
private def midB : Iv := ⟨⟨false,22584549201694⟩,⟨false,22586743161223⟩⟩
private def halfB : Iv := ⟨⟨false,4011982052730⟩,⟨false,4012050007982⟩⟩
private def midDiff : Iv := ⟨⟨true,7810676454569⟩,⟨true,7810560768042⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3890160205840⟩,⟨true,3890099712516⟩⟩,
    ⟨⟨false,129421492878⟩,⟨false,129421917930⟩⟩, ⟨⟨false,822584853⟩,⟨false,822682817⟩⟩,
    ⟨⟨true,15676275⟩,⟨true,15675255⟩⟩, ⟨⟨true,776112⟩,⟨true,776044⟩⟩,
    ⟨⟨false,14921⟩,⟨false,14927⟩⟩, ⟨⟨false,817⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3890100032447⟩,⟨false,3890159918377⟩⟩,
    ⟨⟨false,132002521880⟩,⟨false,132003512597⟩⟩, ⟨⟨false,1175275720⟩,⟨false,1175373485⟩⟩,
    ⟨⟨true,13618686⟩,⟨true,13618557⟩⟩, ⟨⟨true,1043551⟩,⟨true,1043453⟩⟩,
    ⟨⟨false,10930⟩,⟨false,10934⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1167267909948⟩,⟨false,1167599514947⟩⟩, [
        ⟨⟨false,1161000717671⟩,⟨false,1161336104094⟩⟩,
        ⟨⟨true,120129454408⟩,⟨true,120022414388⟩⟩,
        ⟨⟨false,12486471748⟩,⟨false,12505692564⟩⟩, ⟨⟨true,1309945579⟩,⟨true,1307029152⟩⟩,
        ⟨⟨false,137626982⟩,⟨false,138035474⟩⟩, ⟨⟨true,14628919⟩,⟨true,14574243⟩⟩,
        ⟨⟨false,1551712⟩,⟨false,1558846⟩⟩, ⟨⟨true,166981⟩,⟨true,166046⟩⟩,
        ⟨⟨false,17840⟩,⟨false,17990⟩⟩, ⟨⟨true,1965⟩,⟨true,1908⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1167267909948⟩,⟨false,1167599514947⟩⟩,
        ⟨⟨true,120785557020⟩,⟨true,120678455929⟩⟩,
        ⟨⟨false,12555553366⟩,⟨false,12574831643⟩⟩, ⟨⟨true,1317273116⟩,⟨true,1314344891⟩⟩,
        ⟨⟨false,138405909⟩,⟨false,138816306⟩⟩, ⟨⟨true,14712552⟩,⟨true,14657602⟩⟩,
        ⟨⟨false,1560678⟩,⟨false,1567846⟩⟩, ⟨⟨true,167954⟩,⟨true,167014⟩⟩,
        ⟨⟨false,17947⟩,⟨false,18095⟩⟩, ⟨⟨true,1976⟩,⟨true,1920⟩⟩,
        ⟨⟨false,185⟩,⟨false,236⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1970501218451⟩,⟨false,1971009918719⟩⟩, [
        ⟨⟨false,1961970804897⟩,⟨false,1962485453550⟩⟩,
        ⟨⟨true,179949255860⟩,⟨true,179778508993⟩⟩,
        ⟨⟨false,16999579898⟩,⟨false,17027776757⟩⟩, ⟨⟨true,1655822543⟩,⟨true,1651874745⟩⟩,
        ⟨⟨false,164265448⟩,⟨false,164782426⟩⟩, ⟨⟨true,16718454⟩,⟨true,16652872⟩⟩,
        ⟨⟨false,1715405⟩,⟨false,1723632⟩⟩, ⟨⟨true,180101⟩,⟨true,179031⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19063⟩⟩, ⟨⟨true,2074⟩,⟨true,1968⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1970501218451⟩,⟨false,1971009918719⟩⟩,
        ⟨⟨true,180778304989⟩,⟨true,180607486636⟩⟩,
        ⟨⟨false,17082020727⟩,⟨false,17110290404⟩⟩, ⟨⟨true,1664194959⟩,⟨true,1660232954⟩⟩,
        ⟨⟨false,165126478⟩,⟨false,165645654⟩⟩, ⟨⟨true,16808645⟩,⟨true,16742752⟩⟩,
        ⟨⟨false,1724893⟩,⟨false,1733155⟩⟩, ⟨⟨true,181115⟩,⟨true,180043⟩⟩,
        ⟨⟨false,18969⟩,⟨false,19171⟩⟩, ⟨⟨true,2085⟩,⟨true,1980⟩⟩,
        ⟨⟨false,171⟩,⟨false,270⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2507020758037⟩,⟨false,2507613937757⟩⟩, [
        ⟨⟨false,2497911997202⟩,⟨false,2498512053848⟩⟩,
        ⟨⟨true,204443375041⟩,⟨true,204234736263⟩⟩,
        ⟨⟨false,18152848990⟩,⟨false,18184641855⟩⟩, ⟨⟨true,1712075823⟩,⟨true,1707856322⟩⟩,
        ⟨⟨false,167051169⟩,⟨false,167586988⟩⟩, ⟨⟨true,16861266⟩,⟨true,16794406⟩⟩,
        ⟨⟨false,1722707⟩,⟨false,1731050⟩⟩, ⟨⟨true,180513⟩,⟨true,179391⟩⟩,
        ⟨⟨false,18859⟩,⟨false,19111⟩⟩, ⟨⟨true,2106⟩,⟨true,1952⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2507020758037⟩,⟨false,2507613937757⟩⟩,
        ⟨⟨true,205300503543⟩,⟨true,205091787436⟩⟩,
        ⟨⟨false,18236686805⟩,⟨false,18268555490⟩⟩, ⟨⟨true,1720519522⟩,⟨true,1716285519⟩⟩,
        ⟨⟨false,167915865⟩,⟨false,168453914⟩⟩, ⟨⟨true,16951649⟩,⟨true,16884478⟩⟩,
        ⟨⟨false,1732204⟩,⟨false,1740582⟩⟩, ⟨⟨true,181528⟩,⟨true,180404⟩⟩,
        ⟨⟨false,18969⟩,⟨false,19219⟩⟩, ⟨⟨true,2117⟩,⟨true,1964⟩⟩,
        ⟨⟨false,155⟩,⟨false,302⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2854878768791⟩,⟨false,2855505004458⟩⟩, [
        ⟨⟨false,2845710291702⟩,⟨false,2846343574450⟩⟩,
        ⟨⟨true,210192888866⟩,⟨true,209961441761⟩⟩,
        ⟨⟨false,18271620409⟩,⟨false,18304361748⟩⟩, ⟨⟨true,1714838306⟩,⟨true,1710585038⟩⟩,
        ⟨⟨false,167117490⟩,⟨false,167654508⟩⟩, ⟨⟨true,16862998⟩,⟨true,16796061⟩⟩,
        ⟨⟨false,1722730⟩,⟨false,1731121⟩⟩, ⟨⟨true,180545⟩,⟨true,179375⟩⟩,
        ⟨⟨false,18843⟩,⟨false,19143⟩⟩, ⟨⟨true,2138⟩,⟨true,1936⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2854878768791⟩,⟨false,2855505004458⟩⟩,
        ⟨⟨true,211051391840⟩,⟨true,210819864469⟩⟩,
        ⟨⟨false,18355491565⟩,⟨false,18388308972⟩⟩, ⟨⟨true,1723282854⟩,⟨true,1719015078⟩⟩,
        ⟨⟨false,167982205⟩,⟨false,168521457⟩⟩, ⟨⟨true,16953381⟩,⟨true,16886133⟩⟩,
        ⟨⟨false,1732227⟩,⟨false,1740653⟩⟩, ⟨⟨true,181560⟩,⟨true,180388⟩⟩,
        ⟨⟨false,18953⟩,⟨false,19251⟩⟩, ⟨⟨true,2149⟩,⟨true,1948⟩⟩,
        ⟨⟨false,139⟩,⟨false,334⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3073794419566⟩,⟨false,3074442291136⟩⟩, [
        ⟨⟨false,3064599959973⟩,⟨false,3065254998455⟩⟩,
        ⟨⟨true,207385210604⟩,⟨true,207139693043⟩⟩,
        ⟨⟨false,18323261428⟩,⟨false,18356398809⟩⟩, ⟨⟨true,1713753388⟩,⟨true,1709487394⟩⟩,
        ⟨⟨false,167141969⟩,⟨false,167679432⟩⟩, ⟨⟨true,16862437⟩,⟨true,16795446⟩⟩,
        ⟨⟨false,1722725⟩,⟨false,1731164⟩⟩, ⟨⟨true,180561⟩,⟨true,179343⟩⟩,
        ⟨⟨false,18827⟩,⟨false,19175⟩⟩, ⟨⟨true,2154⟩,⟨true,1904⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3073794419566⟩,⟨false,3074442291136⟩⟩,
        ⟨⟨true,208243166225⟩,⟨true,207997571686⟩⟩,
        ⟨⟨false,18407144910⟩,⟨false,18440358413⟩⟩, ⟨⟨true,1722197645⟩,⟨true,1717917142⟩⟩,
        ⟨⟨false,168006692⟩,⟨false,168546388⟩⟩, ⟨⟨true,16952820⟩,⟨true,16885517⟩⟩,
        ⟨⟨false,1732222⟩,⟨false,1740696⟩⟩, ⟨⟨true,181576⟩,⟨true,180356⟩⟩,
        ⟨⟨false,18937⟩,⟨false,19283⟩⟩, ⟨⟨true,2165⟩,⟨true,1916⟩⟩,
        ⟨⟨false,123⟩,⟨false,366⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3207517823507⟩,⟨false,3208189806788⟩⟩, [
        ⟨⟨false,3198198222254⟩,⟨false,3198877682291⟩⟩,
        ⟨⟨true,201724764438⟩,⟨true,201470313729⟩⟩,
        ⟨⟨false,18572760122⟩,⟨false,18606577196⟩⟩, ⟨⟨true,1702350711⟩,⟨true,1698037766⟩⟩,
        ⟨⟨false,167680056⟩,⟨false,168220682⟩⟩, ⟨⟨true,16836349⟩,⟨true,16769123⟩⟩,
        ⟨⟨false,1724001⟩,⟨false,1732496⟩⟩, ⟨⟨true,180519⟩,⟨true,179253⟩⟩,
        ⟨⟨false,18811⟩,⟨false,19207⟩⟩, ⟨⟨true,2170⟩,⟨true,1872⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3207517823507⟩,⟨false,3208189806788⟩⟩,
        ⟨⟨true,202576999632⟩,⟨true,202322480112⟩⟩,
        ⟨⟨false,18656913674⟩,⟨false,18690806722⟩⟩, ⟨⟨true,1710781871⟩,⟨true,1706454392⟩⟩,
        ⟨⟨false,168545426⟩,⟨false,169088292⟩⟩, ⟨⟨true,16926701⟩,⟨true,16859161⟩⟩,
        ⟨⟨false,1733498⟩,⟨false,1742030⟩⟩, ⟨⟨true,181534⟩,⟨true,180266⟩⟩,
        ⟨⟨false,18921⟩,⟨false,19315⟩⟩, ⟨⟨true,2181⟩,⟨true,1884⟩⟩,
        ⟨⟨false,107⟩,⟨false,398⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3286806353973⟩,⟨false,3287499201839⟩⟩, [
        ⟨⟨false,3277277755005⟩,⟨false,3277978378314⟩⟩,
        ⟨⟨true,196023877934⟩,⟨true,195763636128⟩⟩,
        ⟨⟨false,18989499419⟩,⟨false,19024068851⟩⟩, ⟨⟨true,1671465892⟩,⟨true,1667075869⟩⟩,
        ⟨⟨false,169999138⟩,⟨false,170547587⟩⟩, ⟨⟨true,16660044⟩,⟨true,16592013⟩⟩,
        ⟨⟨false,1737549⟩,⟨false,1746150⟩⟩, ⟨⟨true,179488⟩,⟨true,178168⟩⟩,
        ⟨⟨false,18870⟩,⟨false,19314⟩⟩, ⟨⟨true,2185⟩,⟨true,1839⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3286806353973⟩,⟨false,3287499201839⟩⟩,
        ⟨⟨true,196860624987⟩,⟨true,196600323093⟩⟩,
        ⟨⟨false,19074816168⟩,⟨false,19109461575⟩⟩, ⟨⟨true,1679808598⟩,⟨true,1675403975⟩⟩,
        ⟨⟨false,170871312⟩,⟨false,171422016⟩⟩, ⟨⟨true,16749865⟩,⟨true,16681518⟩⟩,
        ⟨⟨false,1747087⟩,⟨false,1755727⟩⟩, ⟨⟨true,180500⟩,⟨true,179178⟩⟩,
        ⟨⟨false,18980⟩,⟨false,19423⟩⟩, ⟨⟨true,2196⟩,⟨true,1851⟩⟩, ⟨⟨false,91⟩,⟨false,430⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3332440045112⟩,⟨false,3333148743670⟩⟩, [
        ⟨⟨false,3322672798351⟩,⟨false,3323389485411⟩⟩,
        ⟨⟨true,191394276193⟩,⟨true,191130239576⟩⟩,
        ⟨⟨false,19464961418⟩,⟨false,19500203338⟩⟩, ⟨⟨true,1622290041⟩,⟨true,1617803989⟩⟩,
        ⟨⟨false,175120767⟩,⟨false,175681808⟩⟩, ⟨⟨true,16123041⟩,⟨true,16053325⟩⟩,
        ⟨⟨false,1794215⟩,⟨false,1803056⟩⟩, ⟨⟨true,173492⟩,⟨true,172098⟩⟩,
        ⟨⟨false,19488⟩,⟨false,19983⟩⟩, ⟨⟨true,2138⟩,⟨true,1744⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3332440045112⟩,⟨false,3333148743670⟩⟩,
        ⟨⟨true,192206340830⟩,⟨true,191942250399⟩⟩,
        ⟨⟨false,19552848922⟩,⟨false,19588167452⟩⟩, ⟨⟨true,1630363162⟩,⟨true,1625862324⟩⟩,
        ⟨⟨false,176021398⟩,⟨false,176584727⟩⟩, ⟨⟨true,16209841⟩,⟨true,16139801⟩⟩,
        ⟨⟨false,1804074⟩,⟨false,1812959⟩⟩, ⟨⟨true,174467⟩,⟨true,173073⟩⟩,
        ⟨⟨false,19603⟩,⟨false,20098⟩⟩, ⟨⟨true,2149⟩,⟨true,1756⟩⟩, ⟨⟨false,76⟩,⟨false,463⟩⟩,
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
    ⟨true, ⟨⟨false,3136327301507⟩,⟨false,3137663517617⟩⟩, [
        ⟨⟨false,3118640577905⟩,⟨false,3119982940378⟩⟩,
        ⟨⟨true,330835146838⟩,⟨true,330481625571⟩⟩,
        ⟨⟨false,35234177519⟩,⟨false,35295956264⟩⟩, ⟨⟨true,3787905282⟩,⟨true,3778528596⟩⟩,
        ⟨⟨false,407490230⟩,⟨false,408816445⟩⟩, ⟨⟨true,44360597⟩,⟨true,44180632⟩⟩,
        ⟨⟨false,4814414⟩,⟨false,4838216⟩⟩, ⟨⟨true,530244⟩,⟨true,527127⟩⟩,
        ⟨⟨false,57960⟩,⟨false,58390⟩⟩, ⟨⟨true,6472⟩,⟨true,6384⟩⟩,
        ⟨⟨false,685⟩,⟨false,742⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3136327301507⟩,⟨false,3137663517617⟩⟩,
        ⟨⟨true,332732660320⟩,⟨true,332378417099⟩⟩,
        ⟨⟨false,35438740810⟩,⟨false,35500755032⟩⟩, ⟨⟨true,3810128575⟩,⟨true,3800708319⟩⟩,
        ⟨⟨false,409907267⟩,⟨false,411240293⟩⟩, ⟨⟨true,44626241⟩,⟨true,44445287⟩⟩,
        ⟨⟨false,4843520⟩,⟨false,4867463⟩⟩, ⟨⟨true,533480⟩,⟨true,530342⟩⟩,
        ⟨⟨false,58316⟩,⟨false,58750⟩⟩, ⟨⟨true,6514⟩,⟨true,6424⟩⟩,
        ⟨⟨false,690⟩,⟨false,747⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4777131095194⟩,⟨false,4779049956221⟩⟩, [
        ⟨⟨false,4754540282605⟩,⟨false,4756468509115⟩⟩,
        ⟨⟨true,456734324070⟩,⟨true,456224079872⟩⟩,
        ⟨⟨false,45012990902⟩,⟨false,45096424136⟩⟩, ⟨⟨true,4559309308⟩,⟨true,4547424809⟩⟩,
        ⟨⟨false,468569022⟩,⟨false,470163276⟩⟩, ⟨⟨true,49285811⟩,⟨true,49078410⟩⟩,
        ⟨⟨false,5210531⟩,⟨false,5237094⟩⟩, ⟨⟨true,562813⟩,⟨true,559400⟩⟩,
        ⟨⟨false,60589⟩,⟨false,61085⟩⟩, ⟨⟨true,6718⟩,⟨true,6578⟩⟩,
        ⟨⟨false,681⟩,⟨false,787⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4777131095194⟩,⟨false,4779049956221⟩⟩,
        ⟨⟨true,459017603528⟩,⟨true,458506484264⟩⟩,
        ⟨⟨false,45248186978⟩,⟨false,45331902342⟩⟩, ⟨⟨true,4583995748⟩,⟨true,4572060986⟩⟩,
        ⟨⟨false,471184745⟩,⟨false,472786598⟩⟩, ⟨⟨true,49567735⟩,⟨true,49359257⟩⟩,
        ⟨⟨false,5240967⟩,⟨false,5267676⟩⟩, ⟨⟨true,566161⟩,⟨true,562725⟩⟩,
        ⟨⟨false,60955⟩,⟨false,61457⟩⟩, ⟨⟨true,6761⟩,⟨true,6619⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5607506984411⟩,⟨false,5609662409386⟩⟩, [
        ⟨⟨false,5583949048460⟩,⟨false,5586114995769⟩⟩,
        ⟨⟨true,496185380870⟩,⟨true,495606707124⟩⟩,
        ⟨⟨false,46941583947⟩,⟨false,47031504764⟩⟩, ⟨⟨true,4656826756⟩,⟨true,4644441914⟩⟩,
        ⟨⟨false,473562253⟩,⟨false,475192093⟩⟩, ⟨⟨true,49550209⟩,⟨true,49340352⟩⟩,
        ⟨⟨false,5224480⟩,⟨false,5251234⟩⟩, ⟨⟨true,563599⟩,⟨true,560132⟩⟩,
        ⟨⟨false,60609⟩,⟨false,61153⟩⟩, ⟨⟨true,6750⟩,⟨true,6562⟩⟩,
        ⟨⟨false,665⟩,⟨false,819⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5607506984411⟩,⟨false,5609662409386⟩⟩,
        ⟨⟨true,498517342528⟩,⟨true,497937762282⟩⟩,
        ⟨⟨false,47179283999⟩,⟨false,47269493512⟩⟩, ⟨⟨true,4681645189⟩,⟨true,4669209456⟩⟩,
        ⟨⟨false,476184981⟩,⟨false,477822465⟩⟩, ⟨⟨true,49832513⟩,⟨true,49621579⟩⟩,
        ⟨⟨false,5254935⟩,⟨false,5281836⟩⟩, ⟨⟨true,566948⟩,⟨true,563460⟩⟩,
        ⟨⟨false,60975⟩,⟨false,61525⟩⟩, ⟨⟨true,6793⟩,⟨true,6603⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6014021004237⟩,⟨false,6016263998904⟩⟩, [
        ⟨⟨false,5990383469411⟩,⟨false,5992637157914⟩⟩,
        ⟨⟨true,503461126060⟩,⟨true,502852638114⟩⟩,
        ⟨⟨false,47099938226⟩,⟨false,47191154644⟩⟩, ⟨⟨true,4660673911⟩,⟨true,4648240869⟩⟩,
        ⟨⟨false,473658260⟩,⟨false,475289857⟩⟩, ⟨⟨true,49552800⟩,⟨true,49342845⟩⟩,
        ⟨⟨false,5224527⟩,⟨false,5251329⟩⟩, ⟨⟨true,563631⟩,⟨true,560116⟩⟩,
        ⟨⟨false,60593⟩,⟨false,61185⟩⟩, ⟨⟨true,6782⟩,⟨true,6546⟩⟩,
        ⟨⟨false,649⟩,⟨false,851⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6014021004237⟩,⟨false,6016263998904⟩⟩,
        ⟨⟨true,505795002216⟩,⟨true,505185602444⟩⟩,
        ⟨⟨false,47337686537⟩,⟨false,47429192036⟩⟩, ⟨⟨true,4685493623⟩,⟨true,4673009674⟩⟩,
        ⟨⟨false,476281022⟩,⟨false,477920265⟩⟩, ⟨⟨true,49835104⟩,⟨true,49624072⟩⟩,
        ⟨⟨false,5254982⟩,⟨false,5281931⟩⟩, ⟨⟨true,566980⟩,⟨true,563444⟩⟩,
        ⟨⟨false,60959⟩,⟨false,61557⟩⟩, ⟨⟨true,6825⟩,⟨true,6587⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6206526294256⟩,⟨false,6208811963780⟩⟩, [
        ⟨⟨false,6182867656561⟩,⟨false,6185164125756⟩⟩,
        ⟨⟨true,501145948063⟩,⟨true,500524243216⟩⟩,
        ⟨⟨false,47141871179⟩,⟨false,47233411614⟩⟩, ⟨⟨true,4659798888⟩,⟨true,4647355734⟩⟩,
        ⟨⟨false,473677972⟩,⟨false,475309926⟩⟩, ⟨⟨true,49552354⟩,⟨true,49342345⟩⟩,
        ⟨⟨false,5224519⟩,⟨false,5251369⟩⟩, ⟨⟨true,563648⟩,⟨true,560085⟩⟩,
        ⟨⟨false,60577⟩,⟨false,61217⟩⟩, ⟨⟨true,6799⟩,⟨true,6515⟩⟩,
        ⟨⟨false,633⟩,⟨false,883⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6206526294256⟩,⟨false,6208811963780⟩⟩,
        ⟨⟨true,503479382858⟩,⟨true,502856768711⟩⟩,
        ⟨⟨false,47379629436⟩,⟨false,47471458952⟩⟩, ⟨⟨true,4684618364⟩,⟨true,4672124303⟩⟩,
        ⟨⟨false,476300740⟩,⟨false,477940340⟩⟩, ⟨⟨true,49834658⟩,⟨true,49623572⟩⟩,
        ⟨⟨false,5254974⟩,⟨false,5281971⟩⟩, ⟨⟨true,566997⟩,⟨true,563413⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61589⟩⟩, ⟨⟨true,6842⟩,⟨true,6556⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6294706540246⟩,⟨false,6297020917894⟩⟩, [
        ⟨⟨false,6270965838211⟩,⟨false,6273291228758⟩⟩,
        ⟨⟨true,497426279258⟩,⟨true,496798527472⟩⟩,
        ⟨⟨false,47305461821⟩,⟨false,47397474628⟩⟩, ⟨⟨true,4652323365⟩,⟨true,4639850206⟩⟩,
        ⟨⟨false,474031419⟩,⟨false,475665388⟩⟩, ⟨⟨true,49535153⟩,⟨true,49324983⟩⟩,
        ⟨⟨false,5225356⟩,⟨false,5252260⟩⟩, ⟨⟨true,563628⟩,⟨true,560016⟩⟩,
        ⟨⟨false,60561⟩,⟨false,61249⟩⟩, ⟨⟨true,6815⟩,⟨true,6483⟩⟩,
        ⟨⟨false,617⟩,⟨false,915⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6294706540246⟩,⟨false,6297020917894⟩⟩,
        ⟨⟨true,499755964378⟩,⟨true,499127307809⟩⟩,
        ⟨⟨false,47543397456⟩,⟨false,47635699254⟩⟩, ⟨⟨true,4677134204⟩,⟨true,4664610121⟩⟩,
        ⟨⟨false,476654620⟩,⟨false,478296232⟩⟩, ⟨⟨true,49817434⟩,⟨true,49606190⟩⟩,
        ⟨⟨false,5255811⟩,⟨false,5282862⟩⟩, ⟨⟨true,566977⟩,⟨true,563343⟩⟩,
        ⟨⟨false,60927⟩,⟨false,61621⟩⟩, ⟨⟨true,6858⟩,⟨true,6524⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6333780022952⟩,⟨false,6336111254967⟩⟩, [
        ⟨⟨false,6309934635626⟩,⟨false,6312277028548⟩⟩,
        ⟨⟨true,494594186912⟩,⟨true,493963552142⟩⟩,
        ⟨⟨false,47514192937⟩,⟨false,47606595976⟩⟩, ⟨⟨true,4636721045⟩,⟨true,4624207009⟩⟩,
        ⟨⟨false,475213790⟩,⟨false,476851693⟩⟩, ⟨⟨true,49444388⟩,⟨true,49233802⟩⟩,
        ⟨⟨false,5232393⟩,⟨false,5259375⟩⟩, ⟨⟨true,563095⟩,⟨true,559432⟩⟩,
        ⟨⟨false,60580⟩,⟨false,61317⟩⟩, ⟨⟨true,6831⟩,⟨true,6451⟩⟩,
        ⟨⟨false,601⟩,⟨false,947⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6333780022952⟩,⟨false,6336111254967⟩⟩,
        ⟨⟨true,496916047150⟩,⟨true,496284511847⟩⟩,
        ⟨⟨false,47752721567⟩,⟨false,47845413711⟩⟩, ⟨⟨true,4661486342⟩,⟨true,4648921354⟩⟩,
        ⟨⟨false,477840532⟩,⟨false,479486081⟩⟩, ⟨⟨true,49726390⟩,⟨true,49514730⟩⟩,
        ⟨⟨false,5262870⟩,⟨false,5290000⟩⟩, ⟨⟨true,566441⟩,⟨true,562758⟩⟩,
        ⟨⟨false,60947⟩,⟨false,61689⟩⟩, ⟨⟨true,6874⟩,⟨true,6492⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6350528488120⟩,⟨false,6352868748412⟩⟩, [
        ⟨⟨false,6326593105324⟩,⟨false,6328944599293⟩⟩,
        ⟨⟨true,492872053689⟩,⟨true,492239829177⟩⟩,
        ⟨⟨false,47693484078⟩,⟨false,47786145434⟩⟩, ⟨⟨true,4617921885⟩,⟨true,4605369613⟩⟩,
        ⟨⟨false,477199050⟩,⟨false,478842085⟩⟩, ⟨⟨true,49233268⟩,⟨true,49022003⟩⟩,
        ⟨⟨false,5254979⟩,⟨false,5282088⟩⟩, ⟨⟨true,560680⟩,⟨true,556961⟩⟩,
        ⟨⟨false,60819⟩,⟨false,61608⟩⟩, ⟨⟨true,6827⟩,⟨true,6399⟩⟩,
        ⟨⟨false,585⟩,⟨false,979⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6350528488120⟩,⟨false,6352868748412⟩⟩,
        ⟨⟨true,495184476777⟩,⟨true,494551354796⟩⟩,
        ⟨⟨false,47933009268⟩,⟨false,48025960106⟩⟩, ⟨⟨true,4642581194⟩,⟨true,4629977876⟩⟩,
        ⟨⟨false,479837141⟩,⟨false,481487840⟩⟩, ⟨⟨true,49514044⟩,⟨true,49301707⟩⟩,
        ⟨⟨false,5285590⟩,⟨false,5312847⟩⟩, ⟨⟨true,564011⟩,⟨true,560271⟩⟩,
        ⟨⟨false,61192⟩,⟨false,61984⟩⟩, ⟨⟨true,6870⟩,⟨true,6440⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,105722271902⟩,⟨false,116294499092⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,105722271902⟩,⟨false,116294499092⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z57B0
