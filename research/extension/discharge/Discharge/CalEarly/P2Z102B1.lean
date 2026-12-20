import Discharge.CalEarly.P2Z102D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z102B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z102D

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

private def midA : Iv := ⟨⟨false,14963217118407⟩,⟨false,14965297746665⟩⟩
private def halfA : Iv := ⟨⟨false,3802947357278⟩,⟨false,3802995648777⟩⟩
private def midB : Iv := ⟨⟨false,22784350058433⟩,⟨false,22786547373783⟩⟩
private def halfB : Iv := ⟨⟨false,4018185582742⟩,⟨false,4018253978346⟩⟩
private def midDiff : Iv := ⟨⟨true,7821249627120⟩,⟨true,7821132940023⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895635286861⟩,⟨true,3895569389141⟩⟩,
    ⟨⟨false,129460747881⟩,⟨false,129461185808⟩⟩, ⟨⟨false,831483312⟩,⟨false,831581513⟩⟩,
    ⟨⟨true,15585366⟩,⟨true,15584325⟩⟩, ⟨⟨true,781876⟩,⟨true,781806⟩⟩,
    ⟨⟨false,14768⟩,⟨false,14775⟩⟩, ⟨⟨false,826⟩,⟨false,830⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895572155093⟩,⟨false,3895632553268⟩⟩,
    ⟨⟨false,132093305054⟩,⟨false,132094309837⟩⟩, ⟨⟨false,1184181395⟩,⟨false,1184279381⟩⟩,
    ⟨⟨true,13608826⟩,⟨true,13608676⟩⟩, ⟨⟨true,1052104⟩,⟨true,1052004⟩⟩,
    ⟨⟨false,10857⟩,⟨false,10862⟩⟩, ⟨⟨false,1373⟩,⟨false,1377⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1193788583318⟩,⟨false,1194130768275⟩⟩, [
        ⟨⟨false,1187366859809⟩,⟨false,1187713489788⟩⟩,
        ⟨⟨true,122975453230⟩,⟨true,122859579497⟩⟩,
        ⟨⟨false,12793088434⟩,⟨false,12814047405⟩⟩, ⟨⟨true,1343494161⟩,⟨true,1340307660⟩⟩,
        ⟨⟨false,141254030⟩,⟨false,141700505⟩⟩, ⟨⟨true,15030909⟩,⟨true,14971171⟩⟩,
        ⟨⟨false,1595320⟩,⟨false,1603107⟩⟩, ⟨⟨true,171873⟩,⟨true,170853⟩⟩,
        ⟨⟨false,18373⟩,⟨false,18531⟩⟩, ⟨⟨true,2027⟩,⟨true,1966⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1193788583318⟩,⟨false,1194130768275⟩⟩,
        ⟨⟨true,123648299620⟩,⟨true,123532390773⟩⟩,
        ⟨⟨false,12863997577⟩,⟨false,12885015988⟩⟩, ⟨⟨true,1351022395⟩,⟨true,1347823374⟩⟩,
        ⟨⟨false,142054926⟩,⟨false,142503444⟩⟩, ⟨⟨true,15116988⟩,⟨true,15056954⟩⟩,
        ⟨⟨false,1604553⟩,⟨false,1612380⟩⟩, ⟨⟨true,172878⟩,⟨true,171849⟩⟩,
        ⟨⟨false,18481⟩,⟨false,18638⟩⟩, ⟨⟨true,2038⟩,⟨true,1979⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2010142771368⟩,⟨false,2010666904455⟩⟩, [
        ⟨⟨false,2001415005895⟩,⟨false,2001946075923⟩⟩,
        ⟨⟨true,183850564775⟩,⟨true,183665649268⟩⟩,
        ⟨⟨false,17390978009⟩,⟨false,17421699079⟩⟩, ⟨⟨true,1696348299⟩,⟨true,1692040242⟩⟩,
        ⟨⟨false,168455330⟩,⟨false,169019660⟩⟩, ⟨⟨true,17167643⟩,⟨true,17096068⟩⟩,
        ⟨⟨false,1762838⟩,⟨false,1771806⟩⟩, ⟨⟨true,185322⟩,⟨true,184153⟩⟩,
        ⟨⟨false,19418⟩,⟨false,19632⟩⟩, ⟨⟨true,2138⟩,⟨true,2026⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2010142771368⟩,⟨false,2010666904455⟩⟩,
        ⟨⟨true,184699824592⟩,⟨true,184514873463⟩⟩,
        ⟨⟨false,17475530391⟩,⟨false,17506326685⟩⟩, ⟨⟨true,1704944882⟩,⟨true,1700621768⟩⟩,
        ⟨⟨false,169340259⟩,⟨false,169906941⟩⟩, ⟨⟨true,17260431⟩,⟨true,17188535⟩⟩,
        ⟨⟨false,1772606⟩,⟨false,1781617⟩⟩, ⟨⟨true,186368⟩,⟨true,185194⟩⟩,
        ⟨⟨false,19528⟩,⟨false,19743⟩⟩, ⟨⟨true,2149⟩,⟨true,2039⟩⟩,
        ⟨⟨false,178⟩,⟨false,278⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2551984952738⟩,⟨false,2552595624262⟩⟩, [
        ⟨⟨false,2542670831497⟩,⟨false,2543289497352⟩⟩,
        ⟨⟨true,208637312092⟩,⟨true,208411327507⟩⟩,
        ⟨⟨false,18559975365⟩,⟨false,18594588191⟩⟩, ⟨⟨true,1753481752⟩,⟨true,1748880405⟩⟩,
        ⟨⟨false,171288265⟩,⟨false,171872888⟩⟩, ⟨⟨true,17313168⟩,⟨true,17240217⟩⟩,
        ⟨⟨false,1770287⟩,⟨false,1779374⟩⟩, ⟨⟨true,185743⟩,⟨true,184523⟩⟩,
        ⟨⟨false,19418⟩,⟨false,19680⟩⟩, ⟨⟨true,2170⟩,⟨true,2010⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2551984952738⟩,⟨false,2552595624262⟩⟩,
        ⟨⟨true,209515085023⟩,⟨true,209289061524⟩⟩,
        ⟨⟨false,18645948689⟩,⟨false,18680639806⟩⟩, ⟨⟨true,1762150959⟩,⟨true,1757534241⟩⟩,
        ⟨⟨false,172176938⟩,⟨false,172763938⟩⟩, ⟨⟨true,17406154⟩,⟨true,17332881⟩⟩,
        ⟨⟨false,1780063⟩,⟨false,1789196⟩⟩, ⟨⟨true,186790⟩,⟨true,185564⟩⟩,
        ⟨⟨false,19528⟩,⟨false,19791⟩⟩, ⟨⟨true,2181⟩,⟨true,2023⟩⟩,
        ⟨⟨false,162⟩,⟨false,310⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2901052873994⟩,⟨false,2901697452404⟩⟩, [
        ⟨⟨false,2891678333798⟩,⟨false,2892331106240⟩⟩,
        ⟨⟨true,214436579860⟩,⟨true,214185930323⟩⟩,
        ⟨⟨false,18680089347⟩,⟨false,18715716666⟩⟩, ⟨⟨true,1756284507⟩,⟨true,1751647196⟩⟩,
        ⟨⟨false,171355677⟩,⟨false,171941574⟩⟩, ⟨⟨true,17314937⟩,⟨true,17241903⟩⟩,
        ⟨⟨false,1770310⟩,⟨false,1779447⟩⟩, ⟨⟨true,185775⟩,⟨true,184507⟩⟩,
        ⟨⟨false,19402⟩,⟨false,19712⟩⟩, ⟨⟨true,2202⟩,⟨true,1994⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2901052873994⟩,⟨false,2901697452404⟩⟩,
        ⟨⟨true,215315746728⟩,⟨true,215065055585⟩⟩,
        ⟨⟨false,18766096576⟩,⟨false,18801802439⟩⟩, ⟨⟨true,1764954581⟩,⟨true,1760301888⟩⟩,
        ⟨⟨false,172244373⟩,⟨false,172832647⟩⟩, ⟨⟨true,17407923⟩,⟨true,17334567⟩⟩,
        ⟨⟨false,1780086⟩,⟨false,1789269⟩⟩, ⟨⟨true,186822⟩,⟨true,185548⟩⟩,
        ⟨⟨false,19512⟩,⟨false,19823⟩⟩, ⟨⟨true,2213⟩,⟨true,2007⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3119313638545⟩,⟨false,3119980260077⟩⟩, [
        ⟨⟨false,3109913391908⟩,⟨false,3110588339968⟩⟩,
        ⟨⟨true,211654036173⟩,⟨true,211388260474⟩⟩,
        ⟨⟨false,18731153497⟩,⟨false,18767201180⟩⟩, ⟨⟨true,1755214095⟩,⟨true,1750563443⟩⟩,
        ⟨⟨false,171379778⟩,⟨false,171966138⟩⟩, ⟨⟨true,17314387⟩,⟨true,17241297⟩⟩,
        ⟨⟨false,1770304⟩,⟨false,1779490⟩⟩, ⟨⟨true,185791⟩,⟨true,184475⟩⟩,
        ⟨⟨false,19386⟩,⟨false,19744⟩⟩, ⟨⟨true,2218⟩,⟨true,1962⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3119313638545⟩,⟨false,3119980260077⟩⟩,
        ⟨⟨true,212532662741⟩,⟨true,212266848820⟩⟩,
        ⟨⟨false,18817172865⟩,⟨false,18853299151⟩⟩, ⟨⟨true,1763883883⟩,⟨true,1759217845⟩⟩,
        ⟨⟨false,172268480⟩,⟨false,172857216⟩⟩, ⟨⟨true,17407373⟩,⟨true,17333961⟩⟩,
        ⟨⟨false,1780080⟩,⟨false,1789312⟩⟩, ⟨⟨true,186838⟩,⟨true,185516⟩⟩,
        ⟨⟨false,19496⟩,⟨false,19855⟩⟩, ⟨⟨true,2229⟩,⟨true,1975⟩⟩,
        ⟨⟨false,130⟩,⟨false,374⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3251768357685⟩,⟨false,3252459209089⟩⟩, [
        ⟨⟨false,3242244497337⟩,⟨false,3242944009706⟩⟩,
        ⟨⟨true,206056022494⟩,⟨true,205780737807⟩⟩,
        ⟨⟨false,18977549454⟩,⟨false,19014325273⟩⟩, ⟨⟨true,1743967708⟩,⟨true,1739267077⟩⟩,
        ⟨⟨false,171909866⟩,⟨false,172499571⟩⟩, ⟨⟨true,17288715⟩,⟨true,17215380⟩⟩,
        ⟨⟨false,1771555⟩,⟨false,1780802⟩⟩, ⟨⟨true,185751⟩,⟨true,184386⟩⟩,
        ⟨⟨false,19370⟩,⟨false,19776⟩⟩, ⟨⟨true,2234⟩,⟨true,1930⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3251768357685⟩,⟨false,3252459209089⟩⟩,
        ⟨⟨true,206929005836⟩,⟨true,206653691573⟩⟩,
        ⟨⟨false,19063834932⟩,⟨false,19100689209⟩⟩, ⟨⟨true,1752624608⟩,⟨true,1747908560⟩⟩,
        ⟨⟨false,172799204⟩,⟨false,173391288⟩⟩, ⟨⟨true,17381671⟩,⟨true,17308013⟩⟩,
        ⟨⟨false,1781334⟩,⟨false,1790624⟩⟩, ⟨⟨true,186798⟩,⟨true,185426⟩⟩,
        ⟨⟨false,19480⟩,⟨false,19887⟩⟩, ⟨⟨true,2245⟩,⟨true,1943⟩⟩,
        ⟨⟨false,114⟩,⟨false,406⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3329787620023⟩,⟨false,3330499243006⟩⟩, [
        ⟨⟨false,3320058378163⟩,⟨false,3320778983579⟩⟩,
        ⟨⟨true,200450531718⟩,⟨true,200169161644⟩⟩,
        ⟨⟨false,19387022556⟩,⟨false,19424594421⟩⟩, ⟨⟨true,1713642102⟩,⟨true,1708859603⟩⟩,
        ⟨⟨false,174185480⟩,⟨false,174783461⟩⟩, ⟨⟨true,17115819⟩,⟨true,17041640⟩⟩,
        ⟨⟨false,1784832⟩,⟨false,1794192⟩⟩, ⟨⟨true,184740⟩,⟨true,183321⟩⟩,
        ⟨⟨false,19429⟩,⟨false,19883⟩⟩, ⟨⟨true,2249⟩,⟨true,1897⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3329787620023⟩,⟨false,3330499243006⟩⟩,
        ⟨⟨true,201308305351⟩,⟨true,201026915236⟩⟩,
        ⟨⟨false,19474449576⟩,⟨false,19512099901⟩⟩, ⟨⟨true,1722212247⟩,⟨true,1717414262⟩⟩,
        ⟨⟨false,175081483⟩,⟨false,175681866⟩⟩, ⟨⟨true,17208258⟩,⟨true,17133754⟩⟩,
        ⟨⟨false,1794652⟩,⟨false,1804056⟩⟩, ⟨⟨true,185782⟩,⟨true,184360⟩⟩,
        ⟨⟨false,19539⟩,⟨false,19994⟩⟩, ⟨⟨true,2260⟩,⟨true,1910⟩⟩, ⟨⟨false,98⟩,⟨false,438⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3374392136178⟩,⟨false,3375119411678⟩⟩, [
        ⟨⟨false,3364429780542⟩,⟨false,3365166268787⟩⟩,
        ⟨⟨true,195927039455⟩,⟨true,195641737348⟩⟩,
        ⟨⟨false,19851414919⟩,⟨false,19889689316⟩⟩, ⟨⟨true,1665628419⟩,⟨true,1660745100⟩⟩,
        ⟨⟨false,179184336⟩,⟨false,179795573⟩⟩, ⟨⟨true,16591860⟩,⟨true,16515918⟩⟩,
        ⟨⟨false,1840099⟩,⟨false,1849715⟩⟩, ⟨⟨true,178894⟩,⟨true,177400⟩⟩,
        ⟨⟨false,20030⟩,⟨false,20537⟩⟩, ⟨⟨true,2205⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3374392136178⟩,⟨false,3375119411678⟩⟩,
        ⟨⟨true,196760711717⟩,⟨true,196475396786⟩⟩,
        ⟨⟨false,19941351303⟩,⟨false,19979704792⟩⟩, ⟨⟨true,1673935502⟩,⟨true,1669036506⟩⟩,
        ⟨⟨false,180108099⟩,⟨false,180721775⟩⟩, ⟨⟨true,16681353⟩,⟨true,16605074⟩⟩,
        ⟨⟨false,1850238⟩,⟨false,1859896⟩⟩, ⟨⟨true,179900⟩,⟨true,178406⟩⟩,
        ⟨⟨false,20147⟩,⟨false,20654⟩⟩, ⟨⟨true,2215⟩,⟨true,1817⟩⟩, ⟨⟨false,83⟩,⟨false,471⟩⟩,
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
    ⟨true, ⟨⟨false,3222331193681⟩,⟨false,3223719148872⟩⟩, [
        ⟨⟨false,3204148675247⟩,⟨false,3205542976176⟩⟩,
        ⟨⟨true,340009517173⟩,⟨true,339642625481⟩⟩,
        ⟨⟨false,36221479972⟩,⟨false,36285580135⟩⟩, ⟨⟨true,3895265366⟩,⟨true,3885537321⟩⟩,
        ⟨⟨false,419151074⟩,⟨false,420526924⟩⟩, ⟨⟨true,45644527⟩,⟨true,45457826⟩⟩,
        ⟨⟨false,4954977⟩,⟨false,4979669⟩⟩, ⟨⟨true,545901⟩,⟨true,542667⟩⟩,
        ⟨⟨false,59685⟩,⟨false,60129⟩⟩, ⟨⟨true,6666⟩,⟨true,6577⟩⟩,
        ⟨⟨false,707⟩,⟨false,764⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩], [
        ⟨⟨false,3222331193681⟩,⟨false,3223719148872⟩⟩,
        ⟨⟨true,341960797608⟩,⟨true,341593155193⟩⟩,
        ⟨⟨false,36431899326⟩,⟨false,36496243817⟩⟩, ⟨⟨true,3918131698⟩,⟨true,3908358465⟩⟩,
        ⟨⟨false,421638701⟩,⟨false,423021622⟩⟩, ⟨⟨true,45918009⟩,⟨true,45730282⟩⟩,
        ⟨⟨false,4984953⟩,⟨false,5009784⟩⟩, ⟨⟨true,549228⟩,⟨true,545980⟩⟩,
        ⟨⟨false,60052⟩,⟨false,60501⟩⟩, ⟨⟨true,6707⟩,⟨true,6619⟩⟩,
        ⟨⟨false,714⟩,⟨false,767⟩⟩, ⟨⟨true,107⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4895591130714⟩,⟨false,4897580753385⟩⟩, [
        ⟨⟨false,4872405232581⟩,⟨false,4874404504651⟩⟩,
        ⟨⟨true,468429002014⟩,⟨true,467900639527⟩⟩,
        ⟨⟨false,46198151440⟩,⟨false,46284549706⟩⟩, ⟨⟨true,4682473874⟩,⟨true,4670164264⟩⟩,
        ⟨⟨false,481492937⟩,⟨false,483144650⟩⟩, ⟨⟨true,50672860⟩,⟨true,50457935⟩⟩,
        ⟨⟨false,5359450⟩,⟨false,5386981⟩⟩, ⟨⟨true,579168⟩,⟨true,575628⟩⟩,
        ⟨⟨false,62372⟩,⟨false,62880⟩⟩, ⟨⟨true,6918⟩,⟨true,6777⟩⟩,
        ⟨⟨false,704⟩,⟨false,809⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩], [
        ⟨⟨false,4895591130714⟩,⟨false,4897580753385⟩⟩,
        ⟨⟨true,470773947457⟩,⟨true,470244676368⟩⟩,
        ⟨⟨false,46439837447⟩,⟨false,46526528039⟩⟩, ⟨⟨true,4707854896⟩,⟨true,4695493217⟩⟩,
        ⟨⟨false,484183440⟩,⟨false,485843042⟩⟩, ⟨⟨true,50962975⟩,⟨true,50746926⟩⟩,
        ⟨⟨false,5390785⟩,⟨false,5418463⟩⟩, ⟨⟨true,582609⟩,⟨true,579054⟩⟩,
        ⟨⟨false,62750⟩,⟨false,63266⟩⟩, ⟨⟨true,6959⟩,⟨true,6822⟩⟩,
        ⟨⟨false,711⟩,⟨false,812⟩⟩, ⟨⟨true,139⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5736008338855⟩,⟨false,5738240983854⟩⟩, [
        ⟨⟨false,5711843543494⟩,⟨false,5714087017584⟩⟩,
        ⟨⟨true,508358673409⟩,⟨true,507760347541⟩⟩,
        ⟨⟨false,48150184601⟩,⟨false,48243209274⟩⟩, ⟨⟨true,4781184773⟩,⟨true,4768364429⟩⟩,
        ⟨⟨false,486547201⟩,⟨false,488235216⟩⟩, ⟨⟨true,50940511⟩,⟨true,50723083⟩⟩,
        ⟨⟨false,5373568⟩,⟨false,5401297⟩⟩, ⟨⟨true,579964⟩,⟨true,576370⟩⟩,
        ⟨⟨false,62392⟩,⟨false,62948⟩⟩, ⟨⟨true,6950⟩,⟨true,6761⟩⟩,
        ⟨⟨false,688⟩,⟨false,841⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩], [
        ⟨⟨false,5736008338855⟩,⟨false,5738240983854⟩⟩,
        ⟨⟨true,510752895879⟩,⟨true,510153629382⟩⟩,
        ⟨⟨false,48394405234⟩,⟨false,48487728936⟩⟩, ⟨⟨true,4806699403⟩,⟨true,4793826358⟩⟩,
        ⟨⟨false,489244791⟩,⟨false,490940749⟩⟩, ⟨⟨true,51231012⟩,⟨true,51012454⟩⟩,
        ⟨⟨false,5404924⟩,⟨false,5432797⟩⟩, ⟨⟨true,583405⟩,⟨true,579796⟩⟩,
        ⟨⟨false,62770⟩,⟨false,63334⟩⟩, ⟨⟨true,6991⟩,⟨true,6806⟩⟩,
        ⟨⟨false,695⟩,⟨false,844⟩⟩, ⟨⟨true,171⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6144294497076⟩,⟨false,6146616761670⟩⟩, [
        ⟨⟨false,6120049865900⟩,⟨false,6122383133539⟩⟩,
        ⟨⟨true,515659467555⟩,⟨true,515030908358⟩⟩,
        ⟨⟨false,48309002701⟩,⟨false,48403338103⟩⟩, ⟨⟨true,4785041261⟩,⟨true,4772172222⟩⟩,
        ⟨⟨false,486643366⟩,⟨false,488333152⟩⟩, ⟨⟨true,50943105⟩,⟨true,50725578⟩⟩,
        ⟨⟨false,5373615⟩,⟨false,5401392⟩⟩, ⟨⟨true,579996⟩,⟨true,576354⟩⟩,
        ⟨⟨false,62376⟩,⟨false,62980⟩⟩, ⟨⟨true,6982⟩,⟨true,6745⟩⟩,
        ⟨⟨false,672⟩,⟨false,873⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩], [
        ⟨⟨false,6144294497076⟩,⟨false,6146616761670⟩⟩,
        ⟨⟨true,518055609077⟩,⟨true,517426103900⟩⟩,
        ⟨⟨false,48553271671⟩,⟨false,48647906492⟩⟩, ⟨⟨true,4810557170⟩,⟨true,4797635412⟩⟩,
        ⟨⟨false,489340989⟩,⟨false,491038720⟩⟩, ⟨⟨true,51233607⟩,⟨true,51014950⟩⟩,
        ⟨⟨false,5404971⟩,⟨false,5432892⟩⟩, ⟨⟨true,583437⟩,⟨true,579780⟩⟩,
        ⟨⟨false,62754⟩,⟨false,63366⟩⟩, ⟨⟨true,7023⟩,⟨true,6790⟩⟩,
        ⟨⟨false,679⟩,⟨false,876⟩⟩, ⟨⟨true,203⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6336141994990⟩,⟨false,6338507586062⟩⟩, [
        ⟨⟨false,6311876240984⟩,⟨false,6314252942344⟩⟩,
        ⟨⟨true,513345191755⟩,⟨true,512703346702⟩⟩,
        ⟨⟨false,48350973362⟩,⟨false,48445634336⟩⟩, ⟨⟨true,4784163835⟩,⟨true,4771284631⟩⟩,
        ⟨⟨false,486663172⟩,⟨false,488353316⟩⟩, ⟨⟨true,50942657⟩,⟨true,50725076⟩⟩,
        ⟨⟨false,5373607⟩,⟨false,5401432⟩⟩, ⟨⟨true,580013⟩,⟨true,576323⟩⟩,
        ⟨⟨false,62360⟩,⟨false,63012⟩⟩, ⟨⟨true,6999⟩,⟨true,6714⟩⟩,
        ⟨⟨false,656⟩,⟨false,905⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩], [
        ⟨⟨false,6336141994990⟩,⟨false,6338507586062⟩⟩,
        ⟨⟨true,515740890698⟩,⟨true,515098102203⟩⟩,
        ⟨⟨false,48595252322⟩,⟨false,48690212725⟩⟩, ⟨⟨true,4809679507⟩,⟨true,4796747583⟩⟩,
        ⟨⟨false,489360800⟩,⟨false,491058889⟩⟩, ⟨⟨true,51233159⟩,⟨true,51014447⟩⟩,
        ⟨⟨false,5404963⟩,⟨false,5432932⟩⟩, ⟨⟨true,583454⟩,⟨true,579749⟩⟩,
        ⟨⟨false,62738⟩,⟨false,63398⟩⟩, ⟨⟨true,7040⟩,⟨true,6759⟩⟩,
        ⟨⟨false,663⟩,⟨false,908⟩⟩, ⟨⟨true,220⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6423331551112⟩,⟨false,6425725948091⟩⟩, [
        ⟨⟨false,6398984433401⟩,⟨false,6401390153785⟩⟩,
        ⟨⟨true,509662202284⟩,⟨true,509014334167⟩⟩,
        ⟨⟨false,48513163565⟩,⟨false,48608296546⟩⟩, ⟨⟨true,4776742864⟩,⟨true,4763833670⟩⟩,
        ⟨⟨false,487014484⟩,⟨false,488706640⟩⟩, ⟨⟨true,50925537⟩,⟨true,50707799⟩⟩,
        ⟨⟨false,5374441⟩,⟨false,5402320⟩⟩, ⟨⟨true,579993⟩,⟨true,576255⟩⟩,
        ⟨⟨false,62344⟩,⟨false,63044⟩⟩, ⟨⟨true,7015⟩,⟨true,6682⟩⟩,
        ⟨⟨false,640⟩,⟨false,937⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩], [
        ⟨⟨false,6423331551112⟩,⟨false,6425725948091⟩⟩,
        ⟨⟨true,512054178855⟩,⟨true,511405371786⟩⟩,
        ⟨⟨false,48757618836⟩,⟨false,48853051154⟩⟩, ⟨⟨true,4802249931⟩,⟨true,4789288013⟩⟩,
        ⟨⟨false,489712541⟩,⟨false,491412642⟩⟩, ⟨⟨true,51216019⟩,⟨true,50997146⟩⟩,
        ⟨⟨false,5405798⟩,⟨false,5433822⟩⟩, ⟨⟨true,583434⟩,⟨true,579680⟩⟩,
        ⟨⟨false,62722⟩,⟨false,63430⟩⟩, ⟨⟨true,7056⟩,⟨true,6727⟩⟩,
        ⟨⟨false,647⟩,⟨false,940⟩⟩, ⟨⟨true,236⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6461659046813⟩,⟨false,6464070187161⟩⟩, [
        ⟨⟨false,6437209009057⟩,⟨false,6439631619377⟩⟩,
        ⟨⟨true,506881025187⟩,⟨true,506230307083⟩⟩,
        ⟨⟨false,48718371966⟩,⟨false,48813891208⟩⟩, ⟨⟨true,4761386870⟩,⟨true,4748437133⟩⟩,
        ⟨⟨false,488179470⟩,⟨false,489875533⟩⟩, ⟨⟨true,50836006⟩,⟨true,50617860⟩⟩,
        ⟨⟨false,5381387⟩,⟨false,5409347⟩⟩, ⟨⟨true,579468⟩,⟨true,575678⟩⟩,
        ⟨⟨false,62363⟩,⟨false,63111⟩⟩, ⟨⟨true,7031⟩,⟨true,6650⟩⟩,
        ⟨⟨false,624⟩,⟨false,969⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩], [
        ⟨⟨false,6461659046813⟩,⟨false,6464070187161⟩⟩,
        ⟨⟨true,509265300292⟩,⟨true,508613647458⟩⟩,
        ⟨⟨false,48963411522⟩,⟨false,49059230215⟩⟩, ⟨⟨true,4786849021⟩,⟨true,4773846522⟩⟩,
        ⟨⟨false,490881021⟩,⟨false,492585035⟩⟩, ⟨⟨true,51126217⟩,⟨true,50906930⟩⟩,
        ⟨⟨false,5412766⟩,⟨false,5440871⟩⟩, ⟨⟨true,582906⟩,⟨true,579101⟩⟩,
        ⟨⟨false,62741⟩,⟨false,63497⟩⟩, ⟨⟨true,7072⟩,⟨true,6695⟩⟩,
        ⟨⟨false,631⟩,⟨false,972⟩⟩, ⟨⟨true,252⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6477955532692⟩,⟨false,6480375558597⟩⟩, [
        ⟨⟨false,6453417743697⟩,⟨false,6455849310991⟩⟩,
        ⟨⟨true,505203617786⟩,⟨true,504551336278⟩⟩,
        ⟨⟨false,48893189880⟩,⟨false,48988962486⟩⟩, ⟨⟨true,4743037674⟩,⟨true,4730050353⟩⟩,
        ⟨⟨false,490119220⟩,⟨false,491820341⟩⟩, ⟨⟨true,50629513⟩,⟨true,50410699⟩⟩,
        ⟨⟨false,5403501⟩,⟨false,5431586⟩⟩, ⟨⟨true,577102⟩,⟨true,573256⟩⟩,
        ⟨⟨false,62599⟩,⟨false,63395⟩⟩, ⟨⟨true,7027⟩,⟨true,6598⟩⟩,
        ⟨⟨false,608⟩,⟨false,1001⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩], [
        ⟨⟨false,6477955532692⟩,⟨false,6480375558597⟩⟩,
        ⟨⟨true,507578681489⟩,⟨true,506925468268⟩⟩,
        ⟨⟨false,49139203161⟩,⟨false,49235275596⟩⟩, ⟨⟨true,4768396155⟩,⟨true,4755355983⟩⟩,
        ⟨⟨false,492831885⟩,⟨false,494540968⟩⟩, ⟨⟨true,50918523⟩,⟨true,50698566⟩⟩,
        ⟨⟨false,5435012⟩,⟨false,5463240⟩⟩, ⟨⟨true,580527⟩,⟨true,576666⟩⟩,
        ⟨⟨false,62977⟩,⟨false,63783⟩⟩, ⟨⟨true,7068⟩,⟨true,6643⟩⟩,
        ⟨⟨false,615⟩,⟨false,1004⟩⟩, ⟨⟨true,268⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,1067794946206⟩,⟨false,1078367173396⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1067794946206⟩,⟨false,1078367173396⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z102B1
