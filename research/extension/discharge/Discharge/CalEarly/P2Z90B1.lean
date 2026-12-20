import Discharge.CalEarly.P2Z90D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z90B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z90D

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

private def midA : Iv := ⟨⟨false,14913289878975⟩,⟨false,14915369885502⟩⟩
private def halfA : Iv := ⟨⟨false,3801790266527⟩,⟨false,3801838409832⟩⟩
private def midB : Iv := ⟨⟨false,22731625794608⟩,⟨false,22733822223069⟩⟩
private def halfB : Iv := ⟨⟨false,4016545649101⟩,⟨false,4016613927739⟩⟩
private def midDiff : Iv := ⟨⟨true,7818452337568⟩,⟨true,7818335915631⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894187178689⟩,⟨true,3894122714762⟩⟩,
    ⟨⟨false,129450280872⟩,⟨false,129450715386⟩⟩, ⟨⟨false,829138462⟩,⟨false,829236598⟩⟩,
    ⟨⟨true,15609165⟩,⟨true,15608130⟩⟩, ⟨⟨true,780356⟩,⟨true,780288⟩⟩,
    ⟨⟨false,14809⟩,⟨false,14814⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894124828465⟩,⟨false,3894185097378⟩⟩,
    ⟨⟨false,132069239019⟩,⟨false,132070240075⟩⟩, ⟨⟨false,1181830678⟩,⟨false,1181928604⟩⟩,
    ⟨⟨true,13611255⟩,⟨true,13611110⟩⟩, ⟨⟨true,1049835⟩,⟨true,1049736⟩⟩,
    ⟨⟨false,10876⟩,⟨false,10881⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1186725592571⟩,⟨false,1187064949271⟩⟩, [
        ⟨⟨false,1180343303358⟩,⟨false,1180686926683⟩⟩,
        ⟨⟨true,122233962516⟩,⟨true,122120457779⟩⟩,
        ⟨⟨false,12714854750⟩,⟨false,12735349522⟩⟩, ⟨⟨true,1335095054⟩,⟨true,1331980348⟩⟩,
        ⟨⟨false,140362877⟩,⟨false,140799309⟩⟩, ⟨⟨true,14933720⟩,⟨true,14875313⟩⟩,
        ⟨⟨false,1584957⟩,⟨false,1592576⟩⟩, ⟨⟨true,170725⟩,⟨true,169731⟩⟩,
        ⟨⟨false,18251⟩,⟨false,18404⟩⟩, ⟨⟨true,2012⟩,⟨true,1953⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1186725592571⟩,⟨false,1187064949271⟩⟩,
        ⟨⟨true,122902618740⟩,⟨true,122789071856⟩⟩,
        ⟨⟨false,12785314753⟩,⟨false,12805868461⟩⟩, ⟨⟨true,1342574795⟩,⟨true,1339447749⟩⟩,
        ⟨⟨false,141158554⟩,⟨false,141596986⟩⟩, ⟨⟨true,15019230⟩,⟨true,14960527⟩⟩,
        ⟨⟨false,1594128⟩,⟨false,1601784⟩⟩, ⟨⟨true,171722⟩,⟨true,170722⟩⟩,
        ⟨⟨false,18357⟩,⟨false,18514⟩⟩, ⟨⟨true,2025⟩,⟨true,1961⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1999593300192⟩,⟨false,2000113309842⟩⟩, [
        ⟨⟨false,1990915488952⟩,⟨false,1991442170345⟩⟩,
        ⟨⟨true,182840089319⟩,⟨true,182658969435⟩⟩,
        ⟨⟨false,17291928400⟩,⟨false,17321976462⟩⟩, ⟨⟨true,1686289585⟩,⟨true,1682077110⟩⟩,
        ⟨⟨false,167434416⟩,⟨false,167986252⟩⟩, ⟨⟨true,17059826⟩,⟨true,16989830⟩⟩,
        ⟨⟨false,1751638⟩,⟨false,1760416⟩⟩, ⟨⟨true,184104⟩,⟨true,182966⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19499⟩⟩, ⟨⟨true,2121⟩,⟨true,2013⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,1999593300192⟩,⟨false,2000113309842⟩⟩,
        ⟨⟨true,183684335141⟩,⟨true,183503169930⟩⟩,
        ⟨⟨false,17375966100⟩,⟨false,17406088771⟩⟩, ⟨⟨true,1694832398⟩,⟨true,1690605076⟩⟩,
        ⟨⟨false,168313701⟩,⟨false,168867846⟩⟩, ⟨⟨true,17152016⟩,⟨true,17081693⟩⟩,
        ⟨⟨false,1761342⟩,⟨false,1770161⟩⟩, ⟨⟨true,185142⟩,⟨true,183998⟩⟩,
        ⟨⟨false,19402⟩,⟨false,19611⟩⟩, ⟨⟨true,2136⟩,⟨true,2021⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2540024336563⟩,⟨false,2540630335998⟩⟩, [
        ⟨⟨false,2530761940676⟩,⟨false,2531375635143⟩⟩,
        ⟨⟨true,207556943361⟩,⟨true,207335601318⟩⟩,
        ⟨⟨false,18457458942⟩,⟨false,18491320880⟩⟩, ⟨⟨true,1743239567⟩,⟨true,1738739407⟩⟩,
        ⟨⟨false,170258058⟩,⟨false,170829813⟩⟩, ⟨⟨true,17204837⟩,⟨true,17133484⟩⟩,
        ⟨⟨false,1759060⟩,⟨false,1767955⟩⟩, ⟨⟨true,184524⟩,⟨true,183333⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19547⟩⟩, ⟨⟨true,2153⟩,⟨true,1997⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2540024336563⟩,⟨false,2540630335998⟩⟩,
        ⟨⟨true,208429612242⟩,⟨true,208208220901⟩⟩,
        ⟨⟨false,18542912851⟩,⟨false,18576852444⟩⟩, ⟨⟨true,1751854748⟩,⟨true,1747339437⟩⟩,
        ⟨⟨false,171141072⟩,⟨false,171715164⟩⟩, ⟨⟨true,17297222⟩,⟨true,17225543⟩⟩,
        ⟨⟨false,1768774⟩,⟨false,1777710⟩⟩, ⟨⟨true,185562⟩,⟨true,184365⟩⟩,
        ⟨⟨false,19402⟩,⟨false,19659⟩⟩, ⟨⟨true,2168⟩,⟨true,2005⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2888772157819⟩,⟨false,2889411837838⟩⟩, [
        ⟨⟨false,2879449446079⟩,⟨false,2880097013184⟩⟩,
        ⟨⟨true,213348053566⟩,⟨true,213102539756⟩⟩,
        ⟨⟨false,18577382846⟩,⟨false,18612242372⟩⟩, ⟨⟨true,1746036843⟩,⟨true,1741501265⟩⟩,
        ⟨⟨false,170325339⟩,⟨false,170898349⟩⟩, ⟨⟨true,17206601⟩,⟨true,17135165⟩⟩,
        ⟨⟨false,1759083⟩,⟨false,1768028⟩⟩, ⟨⟨true,184556⟩,⟨true,183317⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19579⟩⟩, ⟨⟨true,2185⟩,⟨true,1981⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2888772157819⟩,⟨false,2889411837838⟩⟩,
        ⟨⟨true,214222113811⟩,⟨true,213976547949⟩⟩,
        ⟨⟨false,18662870592⟩,⟨false,18697808020⟩⟩, ⟨⟨true,1754652892⟩,⟨true,1750102150⟩⟩,
        ⟨⟨false,171208378⟩,⟨false,171783722⟩⟩, ⟨⟨true,17298987⟩,⟨true,17227225⟩⟩,
        ⟨⟨false,1768797⟩,⟨false,1777783⟩⟩, ⟨⟨true,185594⟩,⟨true,184349⟩⟩,
        ⟨⟨false,19386⟩,⟨false,19691⟩⟩, ⟨⟨true,2200⟩,⟨true,1989⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3107205638495⟩,⟨false,3107867253705⟩⟩, [
        ⟨⟨false,3097857188039⟩,⟨false,3098526819276⟩⟩,
        ⟨⟨true,210562029079⟩,⟨true,210301668500⟩⟩,
        ⟨⟨false,18628518459⟩,⟨false,18663791620⟩⟩, ⟨⟨true,1744964829⟩,⟨true,1740416087⟩⟩,
        ⟨⟨false,170349477⟩,⟨false,170922945⟩⟩, ⟨⟨true,17206051⟩,⟨true,17134558⟩⟩,
        ⟨⟨false,1759077⟩,⟨false,1768071⟩⟩, ⟨⟨true,184572⟩,⟨true,183285⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19611⟩⟩, ⟨⟨true,2201⟩,⟨true,1949⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3107205638495⟩,⟨false,3107867253705⟩⟩,
        ⟨⟨true,211435548285⟩,⟨true,211175139005⟩⟩,
        ⟨⟨false,18714018362⟩,⟨false,18749369482⟩⟩, ⟨⟨true,1753580589⟩,⟨true,1749016685⟩⟩,
        ⟨⟨false,171232524⟩,⟨false,171808326⟩⟩, ⟨⟨true,17298437⟩,⟨true,17226617⟩⟩,
        ⟨⟨false,1768791⟩,⟨false,1777826⟩⟩, ⟨⟨true,185610⟩,⟨true,184317⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19723⟩⟩, ⟨⟨true,2216⟩,⟨true,1957⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3239994250420⟩,⟨false,3240680064291⟩⟩, [
        ⟨⟨false,3230521865608⟩,⟨false,3231216023361⟩⟩,
        ⟨⟨true,204949502275⟩,⟨true,204679784483⟩⟩,
        ⟨⟨false,18875568439⟩,⟨false,18911556734⟩⟩, ⟨⟨true,1733688054⟩,⟨true,1729090158⟩⟩,
        ⟨⟨false,170881013⟩,⟨false,171457778⟩⟩, ⟨⟨true,17180309⟩,⟨true,17108575⟩⟩,
        ⟨⟨false,1760333⟩,⟨false,1769385⟩⟩, ⟨⟨true,184532⟩,⟨true,183195⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19643⟩⟩, ⟨⟨true,2217⟩,⟨true,1917⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3239994250420⟩,⟨false,3240680064291⟩⟩,
        ⟨⟨true,205817363327⟩,⟨true,205547605344⟩⟩,
        ⟨⟨false,18961335169⟩,⟨false,18997401271⟩⟩, ⟨⟨true,1742290890⟩,⟨true,1737677802⟩⟩,
        ⟨⟨false,171764703⟩,⟨false,172343801⟩⟩, ⟨⟨true,17272663⟩,⟨true,17200598⟩⟩,
        ⟨⟨false,1770048⟩,⟨false,1779142⟩⟩, ⟨⟨true,185569⟩,⟨true,184227⟩⟩,
        ⟨⟨false,19354⟩,⟨false,19755⟩⟩, ⟨⟨true,2232⟩,⟨true,1925⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3318346769531⟩,⟨false,3319053379507⟩⟩, [
        ⟨⟨false,3308668135608⟩,⟨false,3309383404906⟩⟩,
        ⟨⟨true,199320093841⟩,⟨true,199044367873⟩⟩,
        ⟨⟨false,19286786180⟩,⟨false,19323558902⟩⟩, ⟨⟨true,1703233522⟩,⟨true,1698555044⟩⟩,
        ⟨⟨false,173166271⟩,⟨false,173751191⟩⟩, ⟨⟨true,17006682⟩,⟨true,16934116⟩⟩,
        ⟨⟨false,1773666⟩,⟨false,1782830⟩⟩, ⟨⟨true,183515⟩,⟨true,182128⟩⟩,
        ⟨⟨false,19301⟩,⟨false,19750⟩⟩, ⟨⟨true,2232⟩,⟨true,1884⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3318346769531⟩,⟨false,3319053379507⟩⟩,
        ⟨⟨true,200172681054⟩,⟨true,199896924221⟩⟩,
        ⟨⟨false,19373699246⟩,⟨false,19410549783⟩⟩, ⟨⟨true,1711749240⟩,⟨true,1707055503⟩⟩,
        ⟨⟨false,174056655⟩,⟨false,174643926⟩⟩, ⟨⟨true,17098518⟩,⟨true,17025618⟩⟩,
        ⟨⟨false,1783421⟩,⟨false,1792625⟩⟩, ⟨⟨true,184551⟩,⟨true,183158⟩⟩,
        ⟨⟨false,19413⟩,⟨false,19862⟩⟩, ⟨⟨true,2247⟩,⟨true,1892⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3363220849193⟩,⟨false,3363943163780⟩⟩, [
        ⟨⟨false,3353307718240⟩,⟨false,3354038917931⟩⟩,
        ⟨⟨true,194769451791⟩,⟨true,194489829610⟩⟩,
        ⟨⟨false,19753946213⟩,⟨false,19791413535⟩⟩, ⟨⟨true,1654935763⟩,⟨true,1650157741⟩⟩,
        ⟨⟨false,178194481⟩,⟨false,178792479⟩⟩, ⟨⟨true,16479672⟩,⟨true,16405361⟩⟩,
        ⟨⟨false,1829254⟩,⟨false,1838669⟩⟩, ⟨⟨true,177632⟩,⟨true,176175⟩⟩,
        ⟨⟨false,19909⟩,⟨false,20410⟩⟩, ⟨⟨true,2187⟩,⟨true,1791⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3363220849193⟩,⟨false,3363943163780⟩⟩,
        ⟨⟨true,195597795652⟩,⟨true,195318149581⟩⟩,
        ⟨⟨false,19843383312⟩,⟨false,19880929086⟩⟩, ⟨⟨true,1663186894⟩,⟨true,1658393424⟩⟩,
        ⟨⟨false,179112784⟩,⟨false,179713171⟩⟩, ⟨⟨true,16568546⟩,⟨true,16493892⟩⟩,
        ⟨⟨false,1839328⟩,⟨false,1848782⟩⟩, ⟨⟨true,178635⟩,⟨true,177170⟩⟩,
        ⟨⟨false,20025⟩,⟨false,20524⟩⟩, ⟨⟨true,2202⟩,⟨true,1798⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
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
    ⟨true, ⟨⟨false,3199380717119⟩,⟨false,3200754811154⟩⟩, [
        ⟨⟨false,3181335409530⟩,⟨false,3182715798013⟩⟩,
        ⟨⟨true,337515537276⟩,⟨true,337152226703⟩⟩,
        ⟨⟨false,35948260958⟩,⟨false,36011733094⟩⟩, ⟨⟨true,3865050383⟩,⟨true,3855418525⟩⟩,
        ⟨⟨false,415815567⟩,⟨false,417177662⟩⟩, ⟨⟨true,45271623⟩,⟨true,45086813⟩⟩,
        ⟨⟨false,4913540⟩,⟨false,4937975⟩⟩, ⟨⟨true,541221⟩,⟨true,538017⟩⟩,
        ⟨⟨false,59162⟩,⟨false,59603⟩⟩, ⟨⟨true,6607⟩,⟨true,6520⟩⟩,
        ⟨⟨false,700⟩,⟨false,756⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3199380717119⟩,⟨false,3200754811154⟩⟩,
        ⟨⟨true,339451683636⟩,⟨true,339087630424⟩⟩,
        ⟨⟨false,36157005151⟩,⟨false,36220719141⟩⟩, ⟨⟨true,3887729927⟩,⟨true,3878053333⟩⟩,
        ⟨⟨false,418282384⟩,⟨false,419651477⟩⟩, ⟨⟨true,45542761⟩,⟨true,45356937⟩⟩,
        ⟨⟨false,4943250⟩,⟨false,4967829⟩⟩, ⟨⟨true,544518⟩,⟨true,541303⟩⟩,
        ⟨⟨false,59526⟩,⟨false,59969⟩⟩, ⟨⟨true,6647⟩,⟨true,6556⟩⟩,
        ⟨⟨false,706⟩,⟨false,761⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4864002957808⟩,⟨false,4865973635105⟩⟩, [
        ⟨⟨false,4840982542952⟩,⟨false,4842962796219⟩⟩,
        ⟨⟨true,465240396120⟩,⟨true,464716881402⟩⟩,
        ⟨⟨false,45868592827⟩,⟨false,45954188118⟩⟩, ⟨⟨true,4647621847⟩,⟨true,4635428892⟩⟩,
        ⟨⟨false,477776167⟩,⟨false,479411906⟩⟩, ⟨⟨true,50268014⟩,⟨true,50055203⟩⟩,
        ⟨⟨false,5315354⟩,⟨false,5342611⟩⟩, ⟨⟨true,574261⟩,⟨true,570756⟩⟩,
        ⟨⟨false,61832⟩,⟨false,62337⟩⟩, ⟨⟨true,6858⟩,⟨true,6717⟩⟩,
        ⟨⟨false,697⟩,⟨false,801⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4864002957808⟩,⟨false,4865973635105⟩⟩,
        ⟨⟨true,467567889419⟩,⟨true,467043475552⟩⟩,
        ⟨⟨false,46108412346⟩,⟨false,46194297106⟩⟩, ⟨⟨true,4672800109⟩,⟨true,4660555596⟩⟩,
        ⟨⟨false,480444527⟩,⟨false,482088075⟩⟩, ⟨⟨true,50555669⟩,⟨true,50341756⟩⟩,
        ⟨⟨false,5346416⟩,⟨false,5373819⟩⟩, ⟨⟨true,577672⟩,⟨true,574152⟩⟩,
        ⟨⟨false,62206⟩,⟨false,62712⟩⟩, ⟨⟨true,6899⟩,⟨true,6754⟩⟩,
        ⟨⟨false,703⟩,⟨false,806⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5701755056736⟩,⟨false,5703967034466⟩⟩, [
        ⟨⟨false,5677759443259⟩,⟨false,5679982170466⟩⟩,
        ⟨⟨true,505030992737⟩,⟨true,504437921576⟩⟩,
        ⟨⟨false,47813259716⟩,⟨false,47905442926⟩⟩, ⟨⟨true,4745931601⟩,⟨true,4733230930⟩⟩,
        ⟨⟨false,482808589⟩,⟨false,484480413⟩⟩, ⟨⟨true,50534435⟩,⟨true,50319135⟩⟩,
        ⟨⟨false,5329404⟩,⟨false,5356856⟩⟩, ⟨⟨true,575053⟩,⟨true,571494⟩⟩,
        ⟨⟨false,61852⟩,⟨false,62405⟩⟩, ⟨⟨true,6890⟩,⟨true,6701⟩⟩,
        ⟨⟨false,681⟩,⟨false,833⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5701755056736⟩,⟨false,5703967034466⟩⟩,
        ⟨⟨true,507407563004⟩,⟨true,506813560838⟩⟩,
        ⟨⟨false,48055602901⟩,⟨false,48148082236⟩⟩, ⟨⟨true,4771242857⟩,⟨true,4758490001⟩⟩,
        ⟨⟨false,485484004⟩,⟨false,487163683⟩⟩, ⟨⟨true,50822475⟩,⟨true,50606071⟩⟩,
        ⟨⟨false,5360486⟩,⟨false,5388085⟩⟩, ⟨⟨true,578465⟩,⟨true,574891⟩⟩,
        ⟨⟨false,62226⟩,⟨false,62780⟩⟩, ⟨⟨true,6931⟩,⟨true,6738⟩⟩,
        ⟨⟨false,687⟩,⟨false,838⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6109572060364⟩,⟨false,6111873112746⟩⟩, [
        ⟨⟨false,6085496778684⟩,⟨false,6087808753671⟩⟩,
        ⟨⟨true,512319286514⟩,⟨true,511696092144⟩⟩,
        ⟨⟨false,47971745889⟩,⟨false,48065235030⟩⟩, ⟨⟨true,4749778711⟩,⟨true,4737029528⟩⟩,
        ⟨⟨false,482904493⟩,⟨false,484578083⟩⟩, ⟨⟨true,50537020⟩,⟨true,50321620⟩⟩,
        ⟨⟨false,5329451⟩,⟨false,5356951⟩⟩, ⟨⟨true,575085⟩,⟨true,571478⟩⟩,
        ⟨⟨false,61836⟩,⟨false,62437⟩⟩, ⟨⟨true,6922⟩,⟨true,6685⟩⟩,
        ⟨⟨false,665⟩,⟨false,865⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6109572060364⟩,⟨false,6111873112746⟩⟩,
        ⟨⟨true,514697771184⟩,⟨true,514073640469⟩⟩,
        ⟨⟨false,48214137280⟩,⟨false,48307922936⟩⟩, ⟨⟨true,4775091246⟩,⟨true,4762289858⟩⟩,
        ⟨⟨false,485579941⟩,⟨false,487261388⟩⟩, ⟨⟨true,50825061⟩,⟨true,50608557⟩⟩,
        ⟨⟨false,5360533⟩,⟨false,5388180⟩⟩, ⟨⟨true,578497⟩,⟨true,574875⟩⟩,
        ⟨⟨false,62210⟩,⟨false,62812⟩⟩, ⟨⟨true,6963⟩,⟨true,6722⟩⟩,
        ⟨⟨false,671⟩,⟨false,870⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6301593043257⟩,⟨false,6303937249604⟩⟩, [
        ⟨⟨false,6277496610526⟩,⟨false,6279851846525⟩⟩,
        ⟨⟨true,510002009910⟩,⟨true,509365547172⟩⟩,
        ⟨⟨false,48013773279⟩,⟨false,48107587812⟩⟩, ⟨⟨true,4748900107⟩,⟨true,4736140764⟩⟩,
        ⟨⟨false,482924324⟩,⟨false,484598273⟩⟩, ⟨⟨true,50536570⟩,⟨true,50321117⟩⟩,
        ⟨⟨false,5329443⟩,⟨false,5356991⟩⟩, ⟨⟨true,575102⟩,⟨true,571447⟩⟩,
        ⟨⟨false,61820⟩,⟨false,62469⟩⟩, ⟨⟨true,6939⟩,⟨true,6654⟩⟩,
        ⟨⟨false,649⟩,⟨false,897⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6301593043257⟩,⟨false,6303937249604⟩⟩,
        ⟨⟨true,512380051418⟩,⟨true,511742654866⟩⟩,
        ⟨⟨false,48256174675⟩,⟨false,48350285727⟩⟩, ⟨⟨true,4774212406⟩,⟨true,4761400852⟩⟩,
        ⟨⟨false,485599778⟩,⟨false,487281584⟩⟩, ⟨⟨true,50824611⟩,⟨true,50608054⟩⟩,
        ⟨⟨false,5360525⟩,⟨false,5388220⟩⟩, ⟨⟨true,578514⟩,⟨true,574844⟩⟩,
        ⟨⟨false,62194⟩,⟨false,62844⟩⟩, ⟨⟨true,6980⟩,⟨true,6691⟩⟩,
        ⟨⟨false,655⟩,⟨false,902⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6389043222244⟩,⟨false,6391416208820⟩⟩, [
        ⟨⟨false,6364865188132⟩,⟨false,6367249417596⟩⟩,
        ⟨⟨true,506308112684⟩,⟨true,505665620141⟩⟩,
        ⟨⟨false,48176438308⟩,⟨false,48270725158⟩⟩, ⟨⟨true,4741457756⟩,⟨true,4728668402⟩⟩,
        ⟨⟨false,483276626⟩,⟨false,484952586⟩⟩, ⟨⟨true,50519406⟩,⟨true,50303790⟩⟩,
        ⟨⟨false,5330280⟩,⟨false,5357881⟩⟩, ⟨⟨true,575082⟩,⟨true,571378⟩⟩,
        ⟨⟨false,61804⟩,⟨false,62501⟩⟩, ⟨⟨true,6955⟩,⟨true,6622⟩⟩,
        ⟨⟨false,633⟩,⟨false,929⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6389043222244⟩,⟨false,6391416208820⟩⟩,
        ⟨⟨true,508682421115⟩,⟨true,508038999257⟩⟩,
        ⟨⟨false,48419016513⟩,⟨false,48513599791⟩⟩, ⟨⟨true,4766761435⟩,⟨true,4753919854⟩⟩,
        ⟨⟨false,485952513⟩,⟨false,487636333⟩⟩, ⟨⟨true,50807423⟩,⟨true,50590704⟩⟩,
        ⟨⟨false,5361364⟩,⟨false,5389111⟩⟩, ⟨⟨true,578494⟩,⟨true,574774⟩⟩,
        ⟨⟨false,62178⟩,⟨false,62876⟩⟩, ⟨⟨true,6996⟩,⟨true,6659⟩⟩,
        ⟨⟨false,639⟩,⟨false,934⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6427566403569⟩,⟨false,6429956162831⟩⟩, [
        ⟨⟨false,6403284945807⟩,⟨false,6405686094932⟩⟩,
        ⟨⟨true,503513025333⟩,⟨true,502867673813⟩⟩,
        ⟨⟨false,48382651573⟩,⟨false,48477325843⟩⟩, ⟨⟨true,4726028202⟩,⟨true,4713198200⟩⟩,
        ⟨⟨false,484447063⟩,⟨false,486126941⟩⟩, ⟨⟨true,50429469⟩,⟨true,50213439⟩⟩,
        ⟨⟨false,5337258⟩,⟨false,5364939⟩⟩, ⟨⟨true,574554⟩,⟨true,570799⟩⟩,
        ⟨⟨false,61823⟩,⟨false,62568⟩⟩, ⟨⟨true,6971⟩,⟨true,6590⟩⟩,
        ⟨⟨false,617⟩,⟨false,961⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6427566403569⟩,⟨false,6429956162831⟩⟩,
        ⟨⟨true,505879595435⟩,⟨true,505233318832⟩⟩,
        ⟨⟨false,48625816794⟩,⟨false,48720787610⟩⟩, ⟨⟨true,4751286758⟩,⟨true,4738404491⟩⟩,
        ⟨⟨false,487126463⟩,⟨false,488814202⟩⟩, ⟨⟨true,50717208⟩,⟨true,50500074⟩⟩,
        ⟨⟨false,5368363⟩,⟨false,5396191⟩⟩, ⟨⟨true,577963⟩,⟨true,574192⟩⟩,
        ⟨⟨false,62197⟩,⟨false,62943⟩⟩, ⟨⟨true,7012⟩,⟨true,6627⟩⟩,
        ⟨⟨false,623⟩,⟨false,966⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6443981102060⟩,⟨false,6446379784390⟩⟩, [
        ⟨⟨false,6419611281389⟩,⟨false,6422021425358⟩⟩,
        ⟨⟨true,501823683993⟩,⟨true,501176761931⟩⟩,
        ⟨⟨false,48558688533⟩,⟨false,48653617523⟩⟩, ⟨⟨true,4707553638⟩,⟨true,4694685868⟩⟩,
        ⟨⟨false,486399792⟩,⟨false,488084749⟩⟩, ⟨⟨true,50221621⟩,⟨true,50004921⟩⟩,
        ⟨⟨false,5359514⟩,⟨false,5387320⟩⟩, ⟨⟨true,572174⟩,⟨true,568364⟩⟩,
        ⟨⟨false,62059⟩,⟨false,62854⟩⟩, ⟨⟨true,6967⟩,⟨true,6538⟩⟩,
        ⟨⟨false,601⟩,⟨false,993⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6443981102060⟩,⟨false,6446379784390⟩⟩,
        ⟨⟨true,504180979792⟩,⟨true,503533135671⟩⟩,
        ⟨⟨false,48802833993⟩,⟨false,48898059907⟩⟩, ⟨⟨true,4732707847⟩,⟨true,4719787719⟩⟩,
        ⟨⟨false,489090376⟩,⟨false,490783207⟩⟩, ⟨⟨true,50508153⟩,⟨true,50290347⟩⟩,
        ⟨⟨false,5390752⟩,⟨false,5418704⟩⟩, ⟨⟨true,575570⟩,⟨true,571741⟩⟩,
        ⟨⟨false,62436⟩,⟨false,63230⟩⟩, ⟨⟨true,7008⟩,⟨true,6575⟩⟩,
        ⟨⟨false,607⟩,⟨false,998⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,814061493642⟩,⟨false,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,814061493642⟩,⟨false,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z90B1
