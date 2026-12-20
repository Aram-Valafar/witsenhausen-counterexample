import Discharge.CalEarly.P2Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z91B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z91D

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

private def midA : Iv := ⟨⟨false,14917449914070⟩,⟨false,14919529972399⟩⟩
private def halfA : Iv := ⟨⟨false,3801886556266⟩,⟨false,3801934711913⟩⟩
private def midB : Iv := ⟨⟨false,22736018675894⟩,⟨false,22738215178229⟩⟩
private def halfB : Iv := ⟨⟨false,4016682205552⟩,⟨false,4016750493923⟩⟩
private def midDiff : Iv := ⟨⟨true,7818685205833⟩,⟨true,7818568761822⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894307741686⟩,⟨true,3894243158268⟩⟩,
    ⟨⟨false,129451149996⟩,⟨false,129451584794⟩⟩, ⟨⟨false,829333921⟩,⟨false,829432062⟩⟩,
    ⟨⟨true,15607179⟩,⟨true,15606142⟩⟩, ⟨⟨true,780483⟩,⟨true,780414⟩⟩,
    ⟨⟨false,14805⟩,⟨false,14811⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894245326360⟩,⟨false,3894305605989⟩⟩,
    ⟨⟨false,132071241156⟩,⟨false,132072242524⟩⟩, ⟨⟨false,1182026517⟩,⟨false,1182124448⟩⟩,
    ⟨⟨true,13611048⟩,⟨true,13610903⟩⟩, ⟨⟨true,1050023⟩,⟨true,1049925⟩⟩,
    ⟨⟨false,10874⟩,⟨false,10879⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1187312285394⟩,⟨false,1187651876751⟩⟩, [
        ⟨⟨false,1180926721136⟩,⟨false,1181270593913⟩⟩,
        ⟨⟨true,122295549298⟩,⟨true,122181848096⟩⟩,
        ⟨⟨false,12721352156⟩,⟨false,12741885422⟩⟩, ⟨⟨true,1335792542⟩,⟨true,1332671882⟩⟩,
        ⟨⟨false,140436876⟩,⟨false,140874142⟩⟩, ⟨⟨true,14941788⟩,⟨true,14883272⟩⟩,
        ⟨⟨false,1585818⟩,⟨false,1593453⟩⟩, ⟨⟨true,170822⟩,⟨true,169821⟩⟩,
        ⟨⟨false,18258⟩,⟨false,18415⟩⟩, ⟨⟨true,2013⟩,⟨true,1953⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1187312285394⟩,⟨false,1187651876751⟩⟩,
        ⟨⟨true,122964553494⟩,⟨true,122850810724⟩⟩,
        ⟨⟨false,12791849452⟩,⟨false,12812441695⟩⟩, ⟨⟨true,1343276306⟩,⟨true,1340143297⟩⟩,
        ⟨⟨false,141232988⟩,⟨false,141672255⟩⟩, ⟨⟨true,15027345⟩,⟨true,14968535⟩⟩,
        ⟨⟨false,1594995⟩,⟨false,1602667⟩⟩, ⟨⟨true,171818⟩,⟨true,170817⟩⟩,
        ⟨⟨false,18371⟩,⟨false,18522⟩⟩, ⟨⟨true,2026⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2000469816365⟩,⟨false,2000990168193⟩⟩, [
        ⟨⟨false,1991787855778⟩,⟨false,1992314901355⟩⟩,
        ⟨⟨true,182924033535⟩,⟨true,182742598737⟩⟩,
        ⟨⟨false,17300155803⟩,⟨false,17330259693⟩⟩, ⟨⟨true,1687124985⟩,⟨true,1682904579⟩⟩,
        ⟨⟨false,167519198⟩,⟨false,168072070⟩⟩, ⟨⟨true,17068780⟩,⟨true,16998650⟩⟩,
        ⟨⟨false,1752570⟩,⟨false,1761365⟩⟩, ⟨⟨true,184205⟩,⟨true,183062⟩⟩,
        ⟨⟨false,19298⟩,⟨false,19510⟩⟩, ⟨⟨true,2122⟩,⟨true,2013⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2000469816365⟩,⟨false,2000990168193⟩⟩,
        ⟨⟨true,183768695789⟩,⟨true,183587216469⟩⟩,
        ⟨⟨false,17384236242⟩,⟨false,17414414793⟩⟩, ⟨⟨true,1695672262⟩,⟨true,1691436997⟩⟩,
        ⟨⟨false,168398955⟩,⟨false,168954133⟩⟩, ⟨⟨true,17161018⟩,⟨true,17090564⟩⟩,
        ⟨⟨false,1762280⟩,⟨false,1771112⟩⟩, ⟨⟨true,185245⟩,⟨true,184102⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19619⟩⟩, ⟨⟨true,2137⟩,⟨true,2026⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2541018245513⟩,⟨false,2541624632691⟩⟩, [
        ⟨⟨false,2531751552988⟩,⟨false,2532365660019⟩⟩,
        ⟨⟨true,207646701024⟩,⟨true,207424973650⟩⟩,
        ⟨⟨false,18465974658⟩,⟨false,18499898903⟩⟩, ⟨⟨true,1744090223⟩,⟨true,1739581670⟩⟩,
        ⟨⟨false,170343611⟩,⟨false,170916435⟩⟩, ⟨⟨true,17213831⟩,⟨true,17142345⟩⟩,
        ⟨⟨false,1759993⟩,⟨false,1768907⟩⟩, ⟨⟨true,184625⟩,⟨true,183429⟩⟩,
        ⟨⟨false,19298⟩,⟨false,19558⟩⟩, ⟨⟨true,2154⟩,⟨true,1997⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2541018245513⟩,⟨false,2541624632691⟩⟩,
        ⟨⟨true,208519793824⟩,⟨true,208298018015⟩⟩,
        ⟨⟨false,18551471701⟩,⟨false,18585473652⟩⟩, ⟨⟨true,1752709890⟩,⟨true,1748186168⟩⟩,
        ⟨⟨false,171227101⟩,⟨false,171802253⟩⟩, ⟨⟨true,17306267⟩,⟨true,17234458⟩⟩,
        ⟨⟨false,1769714⟩,⟨false,1778665⟩⟩, ⟨⟨true,185665⟩,⟨true,184469⟩⟩,
        ⟨⟨false,19416⟩,⟨false,19667⟩⟩, ⟨⟨true,2169⟩,⟨true,2010⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2889792714248⟩,⟨false,2890432800807⟩⟩, [
        ⟨⟨false,2880465697293⟩,⟨false,2881113696398⟩⟩,
        ⟨⟨true,213438490191⟩,⟨true,213192549987⟩⟩,
        ⟨⟨false,18585914382⟩,⟨false,18620837617⟩⟩, ⟨⟨true,1746887957⟩,⟨true,1742343938⟩⟩,
        ⟨⟨false,170410905⟩,⟨false,170984982⟩⟩, ⟨⟨true,17215595⟩,⟨true,17144027⟩⟩,
        ⟨⟨false,1760016⟩,⟨false,1768980⟩⟩, ⟨⟨true,184657⟩,⟨true,183413⟩⟩,
        ⟨⟨false,19282⟩,⟨false,19590⟩⟩, ⟨⟨true,2186⟩,⟨true,1981⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2889792714248⟩,⟨false,2890432800807⟩⟩,
        ⟨⟨true,214312974574⟩,⟨true,214066983180⟩⟩,
        ⟨⟨false,18671445265⟩,⟨false,18706446454⟩⟩, ⟨⟨true,1755508490⟩,⟨true,1750949293⟩⟩,
        ⟨⟨false,171294415⟩,⟨false,171870823⟩⟩, ⟨⟨true,17308033⟩,⟨true,17236140⟩⟩,
        ⟨⟨false,1769737⟩,⟨false,1778738⟩⟩, ⟨⟨true,185697⟩,⟨true,184453⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19699⟩⟩, ⟨⟨true,2201⟩,⟨true,1994⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3108211801888⟩,⟨false,3108873832612⟩⟩, [
        ⟨⟨false,3098859048906⟩,⟨false,3099529121421⟩⟩,
        ⟨⟨true,210652755895⟩,⟨true,210391945612⟩⟩,
        ⟨⟨false,18637044039⟩,⟨false,18672381466⟩⟩, ⟨⟨true,1745816077⟩,⟨true,1741258879⟩⟩,
        ⟨⟨false,170435039⟩,⟨false,171009573⟩⟩, ⟨⟨true,17215045⟩,⟨true,17143420⟩⟩,
        ⟨⟨false,1760010⟩,⟨false,1769023⟩⟩, ⟨⟨true,184673⟩,⟨true,183381⟩⟩,
        ⟨⟨false,19266⟩,⟨false,19622⟩⟩, ⟨⟨true,2202⟩,⟨true,1949⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3108211801888⟩,⟨false,3108873832612⟩⟩,
        ⟨⟨true,211526699296⟩,⟨true,211265841186⟩⟩,
        ⟨⟨false,18722587076⟩,⟨false,18758002514⟩⟩, ⟨⟨true,1754436323⟩,⟨true,1749863944⟩⟩,
        ⟨⟨false,171318557⟩,⟨false,171895423⟩⟩, ⟨⟨true,17307483⟩,⟨true,17235532⟩⟩,
        ⟨⟨false,1769731⟩,⟨false,1778781⟩⟩, ⟨⟨true,185713⟩,⟨true,184421⟩⟩,
        ⟨⟨false,19384⟩,⟨false,19731⟩⟩, ⟨⟨true,2217⟩,⟨true,1962⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3240972570124⟩,⟨false,3241658802107⟩⟩, [
        ⟨⟨false,3231495909530⟩,⟨false,3232190511707⟩⟩,
        ⟨⟨true,205041439527⟩,⟨true,204771259350⟩⟩,
        ⟨⟨false,18884039463⟩,⟨false,18920093112⟩⟩, ⟨⟨true,1734541838⟩,⟨true,1729935420⟩⟩,
        ⟨⟨false,170966453⟩,⟨false,171544291⟩⟩, ⟨⟨true,17189308⟩,⟨true,17117442⟩⟩,
        ⟨⟨false,1761266⟩,⟨false,1770337⟩⟩, ⟨⟨true,184633⟩,⟨true,183291⟩⟩,
        ⟨⟨false,19250⟩,⟨false,19654⟩⟩, ⟨⟨true,2218⟩,⟨true,1917⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3240972570124⟩,⟨false,3241658802107⟩⟩,
        ⟨⟨true,205909726019⟩,⟨true,205639506539⟩⟩,
        ⟨⟨false,18969849269⟩,⟨false,19005980776⟩⟩, ⟨⟨true,1743149163⟩,⟨true,1738527528⟩⟩,
        ⟨⟨false,171850615⟩,⟨false,172430781⟩⟩, ⟨⟨true,17281713⟩,⟨true,17209521⟩⟩,
        ⟨⟨false,1770988⟩,⟨false,1780096⟩⟩, ⟨⟨true,185673⟩,⟨true,184331⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19763⟩⟩, ⟨⟨true,2233⟩,⟨true,1930⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3319297277007⟩,⟨false,3320004303042⟩⟩, [
        ⟨⟨false,3309614439713⟩,⟨false,3310330151891⟩⟩,
        ⟨⟨true,199414027277⟩,⟨true,199137832463⟩⟩,
        ⟨⟨false,19295111585⟩,⟨false,19331950638⟩⟩, ⟨⟨true,1704098069⟩,⟨true,1699410958⟩⟩,
        ⟨⟨false,173250905⟩,⟨false,173836911⟩⟩, ⟨⟨true,17015745⟩,⟨true,16943045⟩⟩,
        ⟨⟨false,1774593⟩,⟨false,1783777⟩⟩, ⟨⟨true,183617⟩,⟨true,182225⟩⟩,
        ⟨⟨false,19309⟩,⟨false,19761⟩⟩, ⟨⟨true,2233⟩,⟨true,1884⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3319297277007⟩,⟨false,3320004303042⟩⟩,
        ⟨⟨true,200267045284⟩,⟨true,199990820505⟩⟩,
        ⟨⟨false,19382067333⟩,⟨false,19418984243⟩⟩, ⟨⟨true,1712618305⟩,⟨true,1707915916⟩⟩,
        ⟨⟨false,174141763⟩,⟨false,174730107⟩⟩, ⟨⟨true,17107629⟩,⟨true,17034600⟩⟩,
        ⟨⟨false,1784356⟩,⟨false,1793577⟩⟩, ⟨⟨true,184655⟩,⟨true,183262⟩⟩,
        ⟨⟨false,19427⟩,⟨false,19870⟩⟩, ⟨⟨true,2248⟩,⟨true,1897⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3364148842131⟩,⟨false,3364871568436⟩⟩, [
        ⟨⟨false,3354231623344⟩,⟨false,3354963261956⟩⟩,
        ⟨⟨true,194865652886⟩,⟨true,194585558846⟩⟩,
        ⟨⟨false,19762040444⟩,⟨false,19799574769⟩⟩, ⟨⟨true,1655824037⟩,⟨true,1651037274⟩⟩,
        ⟨⟨false,178276664⟩,⟨false,178875765⟩⟩, ⟨⟨true,16488988⟩,⟨true,16414544⟩⟩,
        ⟨⟨false,1830155⟩,⟨false,1839592⟩⟩, ⟨⟨true,177738⟩,⟨true,176274⟩⟩,
        ⟨⟨false,19916⟩,⟨false,20421⟩⟩, ⟨⟨true,2188⟩,⟨true,1791⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3364148842131⟩,⟨false,3364871568436⟩⟩,
        ⟨⟨true,195694439400⟩,⟨true,195414322393⟩⟩,
        ⟨⟨false,19851518998⟩,⟨false,19889131816⟩⟩, ⟨⟨true,1664079813⟩,⟨true,1659277585⟩⟩,
        ⟨⟨false,179195426⟩,⟨false,179796900⟩⟩, ⟨⟨true,16577914⟩,⟨true,16503128⟩⟩,
        ⟨⟨false,1840236⟩,⟨false,1849707⟩⟩, ⟨⟨true,178741⟩,⟨true,177278⟩⟩,
        ⟨⟨false,20039⟩,⟨false,20531⟩⟩, ⟨⟨true,2203⟩,⟨true,1803⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3201285852945⟩,⟨false,3202661096278⟩⟩, [
        ⟨⟨false,3183229158185⟩,⟨false,3184610700178⟩⟩,
        ⟨⟨true,337722538853⟩,⟨true,337358931462⟩⟩,
        ⟨⟨false,35970935586⟩,⟨false,36034459774⟩⟩, ⟨⟨true,3867557638⟩,⟨true,3857917806⟩⟩,
        ⟨⟨false,416092320⟩,⟨false,417455553⟩⟩, ⟨⟨true,45302561⟩,⟨true,45117591⟩⟩,
        ⟨⟨false,4916976⟩,⟨false,4941438⟩⟩, ⟨⟨true,541608⟩,⟨true,538408⟩⟩,
        ⟨⟨false,59204⟩,⟨false,59648⟩⟩, ⟨⟨true,6611⟩,⟨true,6522⟩⟩,
        ⟨⟨false,701⟩,⟨false,757⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3201285852945⟩,⟨false,3202661096278⟩⟩,
        ⟨⟨true,339659941051⟩,⟨true,339295590344⟩⟩,
        ⟨⟨false,36179818768⟩,⟨false,36243585013⟩⟩, ⟨⟨true,3890252679⟩,⟨true,3880568073⟩⟩,
        ⟨⟨false,418560860⟩,⟨false,419931100⟩⟩, ⟨⟨true,45573891⟩,⟨true,45387913⟩⟩,
        ⟨⟨false,4946711⟩,⟨false,4971309⟩⟩, ⟨⟨true,544911⟩,⟨true,541693⟩⟩,
        ⟨⟨false,59569⟩,⟨false,60012⟩⟩, ⟨⟨true,6654⟩,⟨true,6564⟩⟩,
        ⟨⟨false,706⟩,⟨false,762⟩⟩, ⟨⟨true,105⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4866625756509⟩,⟨false,4868598004977⟩⟩, [
        ⟨⟨false,4843591606153⟩,⟨false,4845573436602⟩⟩,
        ⟨⟨true,465505102294⟩,⟨true,464981185699⟩⟩,
        ⟨⟨false,45895947110⟩,⟨false,45981608964⟩⟩, ⟨⟨true,4650514208⟩,⟨true,4638311580⟩⟩,
        ⟨⟨false,478084574⟩,⟨false,479721642⟩⟩, ⟨⟨true,50301602⟩,⟨true,50088615⟩⟩,
        ⟨⟨false,5319010⟩,⟨false,5346293⟩⟩, ⟨⟨true,574667⟩,⟨true,571164⟩⟩,
        ⟨⟨false,61877⟩,⟨false,62383⟩⟩, ⟨⟨true,6862⟩,⟨true,6719⟩⟩,
        ⟨⟨false,698⟩,⟨false,802⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4866625756509⟩,⟨false,4868598004977⟩⟩,
        ⟨⟨true,467834043944⟩,⟨true,467309227411⟩⟩,
        ⟨⟨false,46135921506⟩,⟨false,46221873062⟩⟩, ⟨⟨true,4675709293⟩,⟨true,4663455066⟩⟩,
        ⟨⟨false,480754773⟩,⟨false,482399651⟩⟩, ⟨⟨true,50589459⟩,⟨true,50375378⟩⟩,
        ⟨⟨false,5350097⟩,⟨false,5377527⟩⟩, ⟨⟨true,578084⟩,⟨true,574559⟩⟩,
        ⟨⟨false,62249⟩,⟨false,62756⟩⟩, ⟨⟨true,6906⟩,⟨true,6762⟩⟩,
        ⟨⟨false,703⟩,⟨false,807⟩⟩, ⟨⟨true,137⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5704599484438⟩,⟨false,5706813176314⟩⟩, [
        ⟨⟨false,5680589827993⟩,⟨false,5682814275870⟩⟩,
        ⟨⟨true,505307262153⟩,⟨true,504713755342⟩⟩,
        ⟨⟨false,47841226361⟩,⟨false,47933479330⟩⟩, ⟨⟨true,4748857304⟩,⟨true,4736146706⟩⟩,
        ⟨⟨false,483118813⟩,⟨false,484791982⟩⟩, ⟨⟨true,50568126⟩,⟨true,50352649⟩⟩,
        ⟨⟨false,5333065⟩,⟨false,5360544⟩⟩, ⟨⟨true,575460⟩,⟨true,571902⟩⟩,
        ⟨⟨false,61897⟩,⟨false,62451⟩⟩, ⟨⟨true,6894⟩,⟨true,6703⟩⟩,
        ⟨⟨false,682⟩,⟨false,834⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5704599484438⟩,⟨false,5706813176314⟩⟩,
        ⟨⟨true,507685297401⟩,⟨true,507090858780⟩⟩,
        ⟨⟨false,48083725334⟩,⟨false,48176274661⟩⟩, ⟨⟨true,4774185437⟩,⟨true,4761422611⟩⟩,
        ⟨⟨false,485796067⟩,⟨false,487477097⟩⟩, ⟨⟨true,50856368⟩,⟨true,50639791⟩⟩,
        ⟨⟨false,5364173⟩,⟨false,5391799⟩⟩, ⟨⟨true,578877⟩,⟨true,575299⟩⟩,
        ⟨⟨false,62269⟩,⟨false,62824⟩⟩, ⟨⟨true,6938⟩,⟨true,6746⟩⟩,
        ⟨⟨false,687⟩,⟨false,839⟩⟩, ⟨⟨true,169⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6112455535505⟩,⟨false,6114758347311⟩⟩, [
        ⟨⟨false,6088366196910⟩,⟨false,6090679937916⟩⟩,
        ⟨⟨true,512596596073⟩,⟨true,511972956907⟩⟩,
        ⟨⟨false,47999740148⟩,⟨false,48093299446⟩⟩, ⟨⟨true,4752705194⟩,⟨true,4739946068⟩⟩,
        ⟨⟨false,483214737⟩,⟨false,484889677⟩⟩, ⟨⟨true,50570712⟩,⟨true,50355135⟩⟩,
        ⟨⟨false,5333112⟩,⟨false,5360639⟩⟩, ⟨⟨true,575492⟩,⟨true,571886⟩⟩,
        ⟨⟨false,61881⟩,⟨false,62483⟩⟩, ⟨⟨true,6926⟩,⟨true,6687⟩⟩,
        ⟨⟨false,666⟩,⟨false,866⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6112455535505⟩,⟨false,6114758347311⟩⟩,
        ⟨⟨true,514976546110⟩,⟨true,514351969794⟩⟩,
        ⟨⟨false,48242287338⟩,⟨false,48336143387⟩⟩, ⟨⟨true,4778034604⟩,⟨true,4765223234⟩⟩,
        ⟨⟨false,485892025⟩,⟨false,487574825⟩⟩, ⟨⟨true,50858956⟩,⟨true,50642278⟩⟩,
        ⟨⟨false,5364220⟩,⟨false,5391894⟩⟩, ⟨⟨true,578909⟩,⟨true,575283⟩⟩,
        ⟨⟨false,62253⟩,⟨false,62856⟩⟩, ⟨⟨true,6970⟩,⟨true,6730⟩⟩,
        ⟨⟨false,671⟩,⟨false,871⟩⟩, ⟨⟨true,201⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6304462061342⟩,⟨false,6306808041460⟩⟩, [
        ⟨⟨false,6280351574048⟩,⟨false,6282708590427⟩⟩,
        ⟨⟨true,510279569599⟩,⟨true,509642660605⟩⟩,
        ⟨⟨false,48041762806⟩,⟨false,48135647514⟩⟩, ⟨⟨true,4751826687⟩,⟨true,4739057401⟩⟩,
        ⟨⟨false,483234567⟩,⟨false,484909864⟩⟩, ⟨⟨true,50570262⟩,⟨true,50354632⟩⟩,
        ⟨⟨false,5333104⟩,⟨false,5360679⟩⟩, ⟨⟨true,575509⟩,⟨true,571855⟩⟩,
        ⟨⟨false,61865⟩,⟨false,62515⟩⟩, ⟨⟨true,6943⟩,⟨true,6656⟩⟩,
        ⟨⟨false,650⟩,⟨false,898⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6304462061342⟩,⟨false,6306808041460⟩⟩,
        ⟨⟨true,512659076515⟩,⟨true,512021232915⟩⟩,
        ⟨⟨false,48284320001⟩,⟨false,48378501464⟩⟩, ⟨⟨true,4777155864⟩,⟨true,4764334326⟩⟩,
        ⟨⟨false,485911860⟩,⟨false,487595018⟩⟩, ⟨⟨true,50858506⟩,⟨true,50641775⟩⟩,
        ⟨⟨false,5364212⟩,⟨false,5391934⟩⟩, ⟨⟨true,578926⟩,⟨true,575252⟩⟩,
        ⟨⟨false,62237⟩,⟨false,62888⟩⟩, ⟨⟨true,6987⟩,⟨true,6699⟩⟩,
        ⟨⟨false,655⟩,⟨false,903⟩⟩, ⟨⟨true,218⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6391890503743⟩,⟨false,6394265266230⟩⟩, [
        ⟨⟨false,6367698434891⟩,⟨false,6370084446865⟩⟩,
        ⟨⟨true,506586582154⟩,⟨true,505943643921⟩⟩,
        ⟨⟨false,48204388226⟩,⟨false,48298745229⟩⟩, ⟨⟨true,4744386119⟩,⟨true,4731586824⟩⟩,
        ⟨⟨false,483586788⟩,⟨false,485264096⟩⟩, ⟨⟨true,50553101⟩,⟨true,50337309⟩⟩,
        ⟨⟨false,5333941⟩,⟨false,5361569⟩⟩, ⟨⟨true,575489⟩,⟨true,571786⟩⟩,
        ⟨⟨false,61849⟩,⟨false,62547⟩⟩, ⟨⟨true,6959⟩,⟨true,6624⟩⟩,
        ⟨⟨false,634⟩,⟨false,930⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6391890503743⟩,⟨false,6394265266230⟩⟩,
        ⟨⟨true,508962356882⟩,⟨true,508318488544⟩⟩,
        ⟨⟨false,48447122187⟩,⟨false,48541775857⟩⟩, ⟨⟨true,4769706676⟩,⟨true,4756855115⟩⟩,
        ⟨⟨false,486264514⟩,⟨false,487949684⟩⟩, ⟨⟨true,50841321⟩,⟨true,50624429⟩⟩,
        ⟨⟨false,5365051⟩,⟨false,5392825⟩⟩, ⟨⟨true,578906⟩,⟨true,575183⟩⟩,
        ⟨⟨false,62221⟩,⟨false,62920⟩⟩, ⟨⟨true,7003⟩,⟨true,6667⟩⟩,
        ⟨⟨false,639⟩,⟨false,935⟩⟩, ⟨⟨true,234⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6430397349036⟩,⟨false,6432788881767⟩⟩, [
        ⟨⟨false,6406101898569⟩,⟨false,6408504827730⟩⟩,
        ⟨⟨true,503792656033⟩,⟨true,503146859574⟩⟩,
        ⟨⟨false,48410517606⟩,⟨false,48505261932⟩⟩, ⟨⟨true,4728962706⟩,⟨true,4716122772⟩⟩,
        ⟨⟨false,484756772⟩,⟨false,486437995⟩⟩, ⟨⟨true,50463199⟩,⟨true,50246994⟩⟩,
        ⟨⟨false,5340917⟩,⟨false,5368623⟩⟩, ⟨⟨true,574961⟩,⟨true,571207⟩⟩,
        ⟨⟨false,61868⟩,⟨false,62614⟩⟩, ⟨⟨true,6975⟩,⟨true,6592⟩⟩,
        ⟨⟨false,618⟩,⟨false,962⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6430397349036⟩,⟨false,6432788881767⟩⟩,
        ⟨⟨true,506160695515⟩,⟨true,505513973172⟩⟩,
        ⟨⟨false,48653838355⟩,⟨false,48748879468⟩⟩, ⟨⟨true,4754238158⟩,⟨true,4741345919⟩⟩,
        ⟨⟨false,487438006⟩,⟨false,489127099⟩⟩, ⟨⟨true,50751142⟩,⟨true,50533834⟩⟩,
        ⟨⟨false,5372049⟩,⟨false,5399903⟩⟩, ⟨⟨true,578375⟩,⟨true,574602⟩⟩,
        ⟨⟨false,62240⟩,⟨false,62987⟩⟩, ⟨⟨true,7019⟩,⟨true,6635⟩⟩,
        ⟨⟨false,623⟩,⟨false,967⟩⟩, ⟨⟨true,250⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6446802169480⟩,⟨false,6449202622147⟩⟩, [
        ⟨⟨false,6422418407213⟩,⟨false,6424830328060⟩⟩,
        ⟨⟨true,502104311882⟩,⟨true,501456945466⟩⟩,
        ⟨⟨false,48586452706⟩,⟨false,48681451640⟩⟩, ⟨⟨true,4710498618⟩,⟨true,4697620928⟩⟩,
        ⟨⟨false,486708414⟩,⟨false,488394717⟩⟩, ⟨⟨true,50255464⟩,⟨true,50038591⟩⟩,
        ⟨⟨false,5363162⟩,⟨false,5390993⟩⟩, ⟨⟨true,572583⟩,⟨true,568772⟩⟩,
        ⟨⟨false,62104⟩,⟨false,62900⟩⟩, ⟨⟨true,6971⟩,⟨true,6540⟩⟩,
        ⟨⟨false,602⟩,⟨false,994⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6446802169480⟩,⟨false,6449202622147⟩⟩,
        ⟨⟨true,504463082307⟩,⟨true,503814793044⟩⟩,
        ⟨⟨false,48830753152⟩,⟨false,48926049248⟩⟩, ⟨⟨true,4735669778⟩,⟨true,4722739697⟩⟩,
        ⟨⟨false,489400826⟩,⟨false,491095011⟩⟩, ⟨⟨true,50542203⟩,⟨true,50324222⟩⟩,
        ⟨⟨false,5394425⟩,⟨false,5422402⟩⟩, ⟨⟨true,575983⟩,⟨true,572152⟩⟩,
        ⟨⟨false,62478⟩,⟨false,63274⟩⟩, ⟨⟨true,7015⟩,⟨true,6583⟩⟩,
        ⟨⟨false,607⟩,⟨false,999⟩⟩, ⟨⟨true,266⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,835205948022⟩,⟨false,845778175212⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,835205948022⟩,⟨false,845778175212⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z91B1
