import Discharge.CalEarly.P2Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z77B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z77D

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

private def midA : Iv := ⟨⟨false,14857139519247⟩,⟨false,14859218827060⟩⟩
private def halfA : Iv := ⟨⟨false,3800492750548⟩,⟨false,3800540727709⟩⟩
private def midB : Iv := ⟨⟨false,22672336273825⟩,⟨false,22674531706915⟩⟩
private def halfB : Iv := ⟨⟨false,4014704004026⟩,⟨false,4014772152150⟩⟩
private def midDiff : Iv := ⟨⟨true,7815312879856⟩,⟨true,7815196754575⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3892561602905⟩,⟨true,3892498719347⟩⟩,
    ⟨⟨false,129438603272⟩,⟨false,129439033967⟩⟩, ⟨⟨false,826498808⟩,⟨false,826596875⟩⟩,
    ⟨⟨true,15636091⟩,⟨true,15635061⟩⟩, ⟨⟨true,778647⟩,⟨true,778578⟩⟩,
    ⟨⟨false,14853⟩,⟨false,14859⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3892500130236⟩,⟨false,3892560224473⟩⟩,
    ⟨⟨false,132042270122⟩,⟨false,132043267007⟩⟩, ⟨⟨false,1179187814⟩,⟨false,1179285674⟩⟩,
    ⟨⟨true,13614134⟩,⟨true,13613994⟩⟩, ⟨⟨true,1047295⟩,⟨true,1047194⟩⟩,
    ⟨⟨false,10898⟩,⟨false,10903⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1178838674991⟩,⟨false,1179174882744⟩⟩, [
        ⟨⟨false,1172507032622⟩,⟨false,1172847310987⟩⟩,
        ⟨⟨true,121342743282⟩,⟨true,121231856636⟩⟩,
        ⟨⟨false,12614340308⟩,⟨false,12634314083⟩⟩, ⟨⟨true,1323657126⟩,⟨true,1320624374⟩⟩,
        ⟨⟨false,139080276⟩,⟨false,139505036⟩⟩, ⟨⟨true,14787231⟩,⟨true,14730396⟩⟩,
        ⟨⟨false,1568574⟩,⟨false,1575985⟩⟩, ⟨⟨true,168846⟩,⟨true,167873⟩⟩,
        ⟨⟨false,18040⟩,⟨false,18189⟩⟩, ⟨⟨true,1989⟩,⟨true,1928⟩⟩,
        ⟨⟨false,186⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1178838674991⟩,⟨false,1179174882744⟩⟩,
        ⟨⟨true,122005686563⟩,⟨true,121894750236⟩⟩,
        ⟨⟨false,12684154357⟩,⟨false,12704186411⟩⟩, ⟨⟨true,1331063665⟩,⟨true,1328018804⟩⟩,
        ⟨⟨false,139867706⟩,⟨false,140294418⟩⟩, ⟨⟨true,14871796⟩,⟨true,14814681⟩⟩,
        ⟨⟨false,1577635⟩,⟨false,1585089⟩⟩, ⟨⟨true,169827⟩,⟨true,168855⟩⟩,
        ⟨⟨false,18145⟩,⟨false,18299⟩⟩, ⟨⟨true,1997⟩,⟨true,1939⟩⟩,
        ⟨⟨false,188⟩,⟨false,238⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1987806462020⟩,⟨false,1988321878933⟩⟩, [
        ⟨⟨false,1979194352320⟩,⟨false,1979716148508⟩⟩,
        ⟨⟨true,181604222636⟩,⟨true,181427297764⟩⟩,
        ⟨⟨false,17161574946⟩,⟨false,17190865560⟩⟩, ⟨⟨true,1672250575⟩,⟨true,1668147686⟩⟩,
        ⟨⟨false,165930830⟩,⟨false,166468070⟩⟩, ⟨⟨true,16894101⟩,⟨true,16825972⟩⟩,
        ⟨⟨false,1733633⟩,⟨false,1742170⟩⟩, ⟨⟨true,182080⟩,⟨true,180970⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19272⟩⟩, ⟨⟨true,2098⟩,⟨true,1988⟩⟩,
        ⟨⟨false,172⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1987806462020⟩,⟨false,1988321878933⟩⟩,
        ⟨⟨true,182441460948⟩,⟨true,182264480316⟩⟩,
        ⟨⟨false,17244855334⟩,⟨false,17274219760⟩⟩, ⟨⟨true,1680710606⟩,⟨true,1676593140⟩⟩,
        ⟨⟨false,166801054⟩,⟨false,167340547⟩⟩, ⟨⟨true,16985278⟩,⟨true,16916833⟩⟩,
        ⟨⟨false,1743221⟩,⟨false,1751807⟩⟩, ⟨⟨true,183105⟩,⟨true,181995⟩⟩,
        ⟨⟨false,19176⟩,⟨false,19386⟩⟩, ⟨⟨true,2106⟩,⟨true,1999⟩⟩,
        ⟨⟨false,174⟩,⟨false,272⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2526656289830⟩,⟨false,2527257084175⟩⟩, [
        ⟨⟨false,2517462923915⟩,⟨false,2518071082137⟩⟩,
        ⟨⟨true,206213431046⟩,⟨true,205997220239⟩⟩,
        ⟨⟨false,18320538000⟩,⟨false,18353552556⟩⟩, ⟨⟨true,1728804491⟩,⟨true,1724420701⟩⟩,
        ⟨⟨false,168731744⟩,⟨false,169288442⟩⟩, ⟨⟨true,17037761⟩,⟨true,16968307⟩⟩,
        ⟨⟨false,1740976⟩,⟨false,1749634⟩⟩, ⟨⟨true,182495⟩,⟨true,181333⟩⟩,
        ⟨⟨false,19068⟩,⟨false,19320⟩⟩, ⟨⟨true,2130⟩,⟨true,1972⟩⟩,
        ⟨⟨false,156⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2526656289830⟩,⟨false,2527257084175⟩⟩,
        ⟨⟨true,207078896293⟩,⟨true,206862624999⟩⟩,
        ⟨⟨false,18405223119⟩,⟨false,18438314513⟩⟩, ⟨⟨true,1737336219⟩,⟨true,1732937547⟩⟩,
        ⟨⟨false,169605664⟩,⟨false,170164632⟩⟩, ⟨⟨true,17129130⟩,⟨true,17059361⟩⟩,
        ⟨⟨false,1750575⟩,⟨false,1759281⟩⟩, ⟨⟨true,183520⟩,⟨true,182358⟩⟩,
        ⟨⟨false,19176⟩,⟨false,19434⟩⟩, ⟨⟨true,2138⟩,⟨true,1983⟩⟩,
        ⟨⟨false,158⟩,⟨false,304⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2875044858895⟩,⟨false,2875679080846⟩⟩, [
        ⟨⟨false,2865791608019⟩,⟨false,2866433376606⟩⟩,
        ⟨⟨true,211976357614⟩,⟨true,211736520213⟩⟩,
        ⟨⟨false,18439620220⟩,⟨false,18473611153⟩⟩, ⟨⟨true,1731575902⟩,⟨true,1727157444⟩⟩,
        ⟨⟨false,168798278⟩,⟨false,169356202⟩⟩, ⟨⟨true,17039500⟩,⟨true,16969966⟩⟩,
        ⟨⟨false,1740999⟩,⟨false,1749705⟩⟩, ⟨⟨true,182527⟩,⟨true,181317⟩⟩,
        ⟨⟨false,19052⟩,⟨false,19352⟩⟩, ⟨⟨true,2162⟩,⟨true,1956⟩⟩,
        ⟨⟨false,140⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2875044858895⟩,⟨false,2875679080846⟩⟩,
        ⟨⟨true,212843201515⟩,⟨true,212603300801⟩⟩,
        ⟨⟨false,18524338794⟩,⟨false,18558406812⟩⟩, ⟨⟨true,1740108484⟩,⟨true,1735675135⟩⟩,
        ⟨⟨false,169672222⟩,⟨false,170232415⟩⟩, ⟨⟨true,17130871⟩,⟨true,17061021⟩⟩,
        ⟨⟨false,1750598⟩,⟨false,1759352⟩⟩, ⟨⟨true,183552⟩,⟨true,182342⟩⟩,
        ⟨⟨false,19160⟩,⟨false,19466⟩⟩, ⟨⟨true,2170⟩,⟨true,1967⟩⟩,
        ⟨⟨false,142⟩,⟨false,336⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3093672646167⟩,⟨false,3094328682331⟩⟩, [
        ⟨⟨false,3084393466526⟩,⟨false,3085057175138⟩⟩,
        ⟨⟨true,209174468290⟩,⟨true,208920092829⟩⟩,
        ⟨⟨false,18491142110⟩,⟨false,18525540437⟩⟩, ⟨⟨true,1730493657⟩,⟨true,1726062174⟩⟩,
        ⟨⟨false,168822695⟩,⟨false,169381072⟩⟩, ⟨⟨true,17038940⟩,⟨true,16969351⟩⟩,
        ⟨⟨false,1740994⟩,⟨false,1749748⟩⟩, ⟨⟨true,182543⟩,⟨true,181285⟩⟩,
        ⟨⟨false,19036⟩,⟨false,19384⟩⟩, ⟨⟨true,2178⟩,⟨true,1924⟩⟩,
        ⟨⟨false,124⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3093672646167⟩,⟨false,3094328682331⟩⟩,
        ⟨⟨true,210040766070⟩,⟨true,209786330647⟩⟩,
        ⟨⟨false,18575872981⟩,⟨false,18610348443⟩⟩, ⟨⟨true,1739025948⟩,⟨true,1734579570⟩⟩,
        ⟨⟨false,169696645⟩,⟨false,170257292⟩⟩, ⟨⟨true,17130311⟩,⟨true,17060406⟩⟩,
        ⟨⟨false,1750593⟩,⟨false,1759395⟩⟩, ⟨⟨true,183568⟩,⟨true,182310⟩⟩,
        ⟨⟨false,19144⟩,⟨false,19498⟩⟩, ⟨⟨true,2186⟩,⟨true,1935⟩⟩,
        ⟨⟨false,126⟩,⟨false,368⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3226837491378⟩,⟨false,3227517691137⟩⟩, [
        ⟨⟨false,3217433707408⟩,⟨false,3218121900610⟩⟩,
        ⟨⟨true,203538324597⟩,⟨true,203274759485⟩⟩,
        ⟨⟨false,18739544579⟩,⟨false,18774644615⟩⟩, ⟨⟨true,1719141956⟩,⟨true,1714662129⟩⟩,
        ⟨⟨false,169358345⟩,⟨false,169919971⟩⟩, ⟨⟨true,17012972⟩,⟨true,16943144⟩⟩,
        ⟨⟨false,1742263⟩,⟨false,1751074⟩⟩, ⟨⟨true,182501⟩,⟨true,181195⟩⟩,
        ⟨⟨false,19020⟩,⟨false,19416⟩⟩, ⟨⟨true,2194⟩,⟨true,1892⟩⟩,
        ⟨⟨false,108⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3226837491378⟩,⟨false,3227517691137⟩⟩,
        ⟨⟨true,204398926995⟩,⟨true,204135310309⟩⟩,
        ⟨⟨false,18824544325⟩,⟨false,18859721344⟩⟩, ⟨⟨true,1727661218⟩,⟨true,1723166455⟩⟩,
        ⟨⟨false,170232944⟩,⟨false,170796841⟩⟩, ⟨⟨true,17104311⟩,⟨true,17034164⟩⟩,
        ⟨⟨false,1751864⟩,⟨false,1760722⟩⟩, ⟨⟨true,183526⟩,⟨true,182220⟩⟩,
        ⟨⟨false,19128⟩,⟨false,19530⟩⟩, ⟨⟨true,2202⟩,⟨true,1903⟩⟩,
        ⟨⟨false,110⟩,⟨false,400⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3305566203312⟩,⟨false,3306267226772⟩⟩, [
        ⟨⟨false,3295954880940⟩,⟨false,3296664206814⟩⟩,
        ⟨⟨true,197877644195⟩,⟨true,197608155978⟩⟩,
        ⟨⟨false,19153349091⟩,⟨false,19189221339⟩⟩, ⟨⟨true,1688474157⟩,⟨true,1683915054⟩⟩,
        ⟨⟨false,171661182⟩,⟨false,172230843⟩⟩, ⟨⟨true,16837895⟩,⟨true,16767246⟩⟩,
        ⟨⟨false,1755717⟩,⟨false,1764638⟩⟩, ⟨⟨true,181479⟩,⟨true,180117⟩⟩,
        ⟨⟨false,19079⟩,⟨false,19523⟩⟩, ⟨⟨true,2209⟩,⟨true,1859⟩⟩, ⟨⟨false,92⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3305566203312⟩,⟨false,3306267226772⟩⟩,
        ⟨⟨true,198722866383⟩,⟨true,198453335685⟩⟩,
        ⟨⟨false,19239503952⟩,⟨false,19275453185⟩⟩, ⟨⟨true,1696905576⟩,⟨true,1692331470⟩⟩,
        ⟨⟨false,172542536⟩,⟨false,173114485⟩⟩, ⟨⟨true,16928708⟩,⟨true,16857736⟩⟩,
        ⟨⟨false,1765358⟩,⟨false,1774326⟩⟩, ⟨⟨true,182497⟩,⟨true,181139⟩⟩,
        ⟨⟨false,19187⟩,⟨false,19637⟩⟩, ⟨⟨true,2217⟩,⟨true,1870⟩⟩, ⟨⟨false,94⟩,⟨false,432⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3350745137548⟩,⟨false,3351461924371⟩⟩, [
        ⟨⟨false,3340897502951⟩,⟨false,3341622813043⟩⟩,
        ⟨⟨true,193293865727⟩,⟨true,193020520502⟩⟩,
        ⟨⟨false,19624137678⟩,⟨false,19660696149⟩⟩, ⟨⟨true,1639778206⟩,⟨true,1635120871⟩⟩,
        ⟨⟨false,176733200⟩,⟨false,177315764⟩⟩, ⟨⟨true,16306053⟩,⟨true,16233678⟩⟩,
        ⟨⟨false,1811840⟩,⟨false,1821011⟩⟩, ⟨⟨true,175537⟩,⟨true,174103⟩⟩,
        ⟨⟨false,19693⟩,⟨false,20187⟩⟩, ⟨⟨true,2163⟩,⟨true,1764⟩⟩, ⟨⟨false,77⟩,⟨false,465⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3350745137548⟩,⟨false,3351461924371⟩⟩,
        ⟨⟨true,194114645328⟩,⟨true,193841264324⟩⟩,
        ⟨⟨false,19712838497⟩,⟨false,19749474596⟩⟩, ⟨⟨true,1647942619⟩,⟨true,1643270092⟩⟩,
        ⟨⟨false,177642742⟩,⟨false,178227629⟩⟩, ⟨⟨true,16393873⟩,⟨true,16321167⟩⟩,
        ⟨⟨false,1821803⟩,⟨false,1831018⟩⟩, ⟨⟨true,176521⟩,⟨true,175091⟩⟩,
        ⟨⟨false,19804⟩,⟨false,20303⟩⟩, ⟨⟨true,2170⟩,⟨true,1775⟩⟩, ⟨⟨false,79⟩,⟨false,465⟩⟩,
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
    ⟨true, ⟨⟨false,3173792253431⟩,⟨false,3175150940827⟩⟩, [
        ⟨⟨false,3155881552114⟩,⟨false,3157246467605⟩⟩,
        ⟨⟨true,334906289355⟩,⟨true,334546973702⟩⟩,
        ⟨⟨false,35680176557⟩,⟨false,35742971208⟩⟩, ⟨⟨true,3837225654⟩,⟨true,3827693381⟩⟩,
        ⟨⟨false,412934901⟩,⟨false,414283369⟩⟩, ⟨⟨true,44969262⟩,⟨true,44786238⟩⟩,
        ⟨⟨false,4882057⟩,⟨false,4906267⟩⟩, ⟨⟨true,537883⟩,⟨true,534710⟩⟩,
        ⟨⟨false,58813⟩,⟨false,59253⟩⟩, ⟨⟨true,6569⟩,⟨true,6480⟩⟩,
        ⟨⟨false,697⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩], [
        ⟨⟨false,3173792253431⟩,⟨false,3175150940827⟩⟩,
        ⟨⟨true,336828506771⟩,⟨true,336468455953⟩⟩,
        ⟨⟨false,35887474237⟩,⟨false,35950508380⟩⟩, ⟨⟨true,3859753836⟩,⟨true,3850177252⟩⟩,
        ⟨⟨false,415385905⟩,⟨false,416741306⟩⟩, ⟨⟨true,45238732⟩,⟨true,45054703⟩⟩,
        ⟨⟨false,4911595⟩,⟨false,4935944⟩⟩, ⟨⟨true,541166⟩,⟨true,537975⟩⟩,
        ⟨⟨false,59173⟩,⟨false,59615⟩⟩, ⟨⟨true,6611⟩,⟨true,6522⟩⟩,
        ⟨⟨false,701⟩,⟨false,757⟩⟩, ⟨⟨true,106⟩,⟨true,56⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4828764015480⟩,⟨false,4830713624788⟩⟩, [
        ⟨⟨false,4805902836459⟩,⟨false,4807861928589⟩⟩,
        ⟨⟨true,461945009928⟩,⟨true,461426914362⟩⟩,
        ⟨⟨false,45551432694⟩,⟨false,45636165967⟩⟩, ⟨⟨true,4616239024⟩,⟨true,4604165677⟩⟩,
        ⟨⟨false,474639457⟩,⟨false,476259573⟩⟩, ⟨⟨true,49946912⟩,⟨true,49736076⟩⟩,
        ⟨⟨false,5282531⟩,⟨false,5309541⟩⟩, ⟨⟨true,570827⟩,⟨true,567351⟩⟩,
        ⟨⟨false,61477⟩,⟨false,61979⟩⟩, ⟨⟨true,6819⟩,⟨true,6676⟩⟩,
        ⟨⟨false,693⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩], [
        ⟨⟨false,4828764015480⟩,⟨false,4830713624788⟩⟩,
        ⟨⟨true,464256797337⟩,⟨true,463737811237⟩⟩,
        ⟨⟨false,45789677178⟩,⟨false,45874697228⟩⟩, ⟨⟨true,4641256570⟩,⟨true,4629132127⟩⟩,
        ⟨⟨false,477291335⟩,⟨false,478919187⟩⟩, ⟨⟨true,50232846⟩,⟨true,50020922⟩⟩,
        ⟨⟨false,5313412⟩,⟨false,5340574⟩⟩, ⟨⟨true,574221⟩,⟨true,570726⟩⟩,
        ⟨⟨false,61848⟩,⟨false,62352⟩⟩, ⟨⟨true,6864⟩,⟨true,6719⟩⟩,
        ⟨⟨false,698⟩,⟨false,802⟩⟩, ⟨⟨true,138⟩,⟨true,40⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5663532338574⟩,⟨false,5665721327319⟩⟩, [
        ⟨⟨false,5639697932144⟩,⟨false,5641897570553⟩⟩,
        ⟨⟨true,501625446246⟩,⟨true,501038258286⟩⟩,
        ⟨⟨false,47492183395⟩,⟨false,47583466999⟩⟩, ⟨⟨true,4714418858⟩,⟨true,4701840243⟩⟩,
        ⟨⟨false,479668780⟩,⟨false,481324831⟩⟩, ⟨⟨true,50213338⟩,⟨true,50000023⟩⟩,
        ⟨⟨false,5296591⟩,⟨false,5323796⟩⟩, ⟨⟨true,571620⟩,⟨true,568089⟩⟩,
        ⟨⟨false,61497⟩,⟨false,62047⟩⟩, ⟨⟨true,6851⟩,⟨true,6660⟩⟩,
        ⟨⟨false,677⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩], [
        ⟨⟨false,5663532338574⟩,⟨false,5665721327319⟩⟩,
        ⟨⟨true,503986246222⟩,⟨true,503398135991⟩⟩,
        ⟨⟨false,47732949971⟩,⟨false,47824526987⟩⟩, ⟨⟨true,4739569408⟩,⟨true,4726939067⟩⟩,
        ⟨⟨false,482327714⟩,⟨false,483991558⟩⟩, ⟨⟨true,50499660⟩,⟨true,50285249⟩⟩,
        ⟨⟨false,5327491⟩,⟨false,5354850⟩⟩, ⟨⟨true,575014⟩,⟨true,571466⟩⟩,
        ⟨⟨false,61868⟩,⟨false,62420⟩⟩, ⟨⟨true,6896⟩,⟨true,6703⟩⟩,
        ⟨⟨false,682⟩,⟨false,834⟩⟩, ⟨⟨true,170⟩,⟨true,24⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6070823068122⟩,⟨false,6073100522172⟩⟩, [
        ⟨⟨false,6046908783528⟩,⟨false,6049197060077⟩⟩,
        ⟨⟨true,508921977464⟩,⟨true,508304795785⟩⟩,
        ⟨⟨false,47651090878⟩,⟨false,47743677930⟩⟩, ⟨⟨true,4718281665⟩,⟨true,4705654545⟩⟩,
        ⟨⟨false,479765224⟩,⟨false,481423043⟩⟩, ⟨⟨true,50215941⟩,⟨true,50002528⟩⟩,
        ⟨⟨false,5296638⟩,⟨false,5323893⟩⟩, ⟨⟨true,571652⟩,⟨true,568073⟩⟩,
        ⟨⟨false,61481⟩,⟨false,62079⟩⟩, ⟨⟨true,6883⟩,⟨true,6644⟩⟩,
        ⟨⟨false,661⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩], [
        ⟨⟨false,6070823068122⟩,⟨false,6073100522172⟩⟩,
        ⟨⟨true,511284699701⟩,⟨true,510666590401⟩⟩,
        ⟨⟨false,47891905931⟩,⟨false,47984786786⟩⟩, ⟨⟨true,4743433501⟩,⟨true,4730754635⟩⟩,
        ⟨⟨false,482424192⟩,⟨false,484089803⟩⟩, ⟨⟨true,50502264⟩,⟨true,50287755⟩⟩,
        ⟨⟨false,5327538⟩,⟨false,5354947⟩⟩, ⟨⟨true,575046⟩,⟨true,571450⟩⟩,
        ⟨⟨false,61852⟩,⟨false,62452⟩⟩, ⟨⟨true,6928⟩,⟨true,6687⟩⟩,
        ⟨⟨false,666⟩,⟨false,866⟩⟩, ⟨⟨true,202⟩,⟨true,8⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6263039220700⟩,⟨false,6265359635202⟩⟩, [
        ⟨⟨false,6239103880547⟩,⟨false,6241435223697⟩⟩,
        ⟨⟨true,506611826986⟩,⟨true,505981400311⟩⟩,
        ⟨⟨false,47692928762⟩,⟨false,47785840109⟩⟩, ⟨⟨true,4717408618⟩,⟨true,4704771385⟩⟩,
        ⟨⟨false,479784894⟩,⟨false,481443069⟩⟩, ⟨⟨true,50215495⟩,⟨true,50002029⟩⟩,
        ⟨⟨false,5296630⟩,⟨false,5323933⟩⟩, ⟨⟨true,571669⟩,⟨true,568042⟩⟩,
        ⟨⟨false,61465⟩,⟨false,62111⟩⟩, ⟨⟨true,6900⟩,⟨true,6613⟩⟩,
        ⟨⟨false,645⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩], [
        ⟨⟨false,6263039220700⟩,⟨false,6265359635202⟩⟩,
        ⟨⟨true,508974108853⟩,⟨true,508342757087⟩⟩,
        ⟨⟨false,47933753739⟩,⟨false,48026958890⟩⟩, ⟨⟨true,4742560221⟩,⟨true,4729871241⟩⟩,
        ⟨⟨false,482443867⟩,⟨false,484109833⟩⟩, ⟨⟨true,50501818⟩,⟨true,50287256⟩⟩,
        ⟨⟨false,5327530⟩,⟨false,5354987⟩⟩, ⟨⟨true,575063⟩,⟨true,571419⟩⟩,
        ⟨⟨false,61836⟩,⟨false,62484⟩⟩, ⟨⟨true,6945⟩,⟨true,6656⟩⟩,
        ⟨⟨false,650⟩,⟨false,898⟩⟩, ⟨⟨true,219⟩,⟨false,23⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6350783164053⟩,⟨false,6353132329808⟩⟩, [
        ⟨⟨false,6326766157382⟩,⟨false,6329126464791⟩⟩,
        ⟨⟨true,502910416516⟩,⟨true,502273954521⟩⟩,
        ⟨⟨false,47855724676⟩,⟨false,47949107835⟩⟩, ⟨⟨true,4709968874⟩,⟨true,4697301681⟩⟩,
        ⟨⟨false,480136686⟩,⟨false,481796868⟩⟩, ⟨⟨true,50198372⟩,⟨true,49984746⟩⟩,
        ⟨⟨false,5297462⟩,⟨false,5324821⟩⟩, ⟨⟨true,571650⟩,⟨true,567974⟩⟩,
        ⟨⟨false,61449⟩,⟨false,62143⟩⟩, ⟨⟨true,6916⟩,⟨true,6581⟩⟩,
        ⟨⟨false,629⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩], [
        ⟨⟨false,6350783164053⟩,⟨false,6353132329808⟩⟩,
        ⟨⟨true,505268966626⟩,⟨true,504631584040⟩⟩,
        ⟨⟨false,48096726204⟩,⟨false,48190403077⟩⟩, ⟨⟨true,4735111874⟩,⟨true,4722392927⟩⟩,
        ⟨⟨false,482796089⟩,⟨false,484464061⟩⟩, ⟨⟨true,50484673⟩,⟨true,50269953⟩⟩,
        ⟨⟨false,5328362⟩,⟨false,5355876⟩⟩, ⟨⟨true,575044⟩,⟨true,571351⟩⟩,
        ⟨⟨false,61820⟩,⟨false,62516⟩⟩, ⟨⟨true,6961⟩,⟨true,6624⟩⟩,
        ⟨⟨false,634⟩,⟨false,930⟩⟩, ⟨⟨true,235⟩,⟨false,55⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6389527396873⟩,⟨false,6391893368262⟩⟩, [
        ⟨⟨false,6365406551436⟩,⟨false,6367783811772⟩⟩,
        ⟨⟨true,500101716955⟩,⟨true,499462387220⟩⟩,
        ⟨⟨false,48062766728⟩,⟨false,48156538152⟩⟩, ⟨⟨true,4694490143⟩,⟨true,4681782256⟩⟩,
        ⟨⟨false,481309898⟩,⟨false,482974000⟩⟩, ⟨⟨true,50108294⟩,⟨true,49894253⟩⟩,
        ⟨⟨false,5304447⟩,⟨false,5331886⟩⟩, ⟨⟨true,571122⟩,⟨true,567395⟩⟩,
        ⟨⟨false,61468⟩,⟨false,62210⟩⟩, ⟨⟨true,6932⟩,⟨true,6549⟩⟩,
        ⟨⟨false,613⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩], [
        ⟨⟨false,6389527396873⟩,⟨false,6391893368262⟩⟩,
        ⟨⟨true,502452504119⟩,⟨true,501812258021⟩⟩,
        ⟨⟨false,48304356658⟩,⟨false,48398421916⟩⟩, ⟨⟨true,4719587948⟩,⟨true,4706828274⟩⟩,
        ⟨⟨false,483972819⟩,⟨false,485644709⟩⟩, ⟨⟨true,50394317⟩,⟨true,50179184⟩⟩,
        ⟨⟨false,5335367⟩,⟨false,5362961⟩⟩, ⟨⟨true,574513⟩,⟨true,570770⟩⟩,
        ⟨⟨false,61839⟩,⟨false,62583⟩⟩, ⟨⟨true,6977⟩,⟨true,6592⟩⟩,
        ⟨⟨false,618⟩,⟨false,962⟩⟩, ⟨⟨true,251⟩,⟨false,87⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6406075930914⟩,⟨false,6408450867688⟩⟩, [
        ⟨⟨false,6381866123317⟩,⟨false,6384252421177⟩⟩,
        ⟨⟨true,498399755581⟩,⟨true,497758848175⟩⟩,
        ⟨⟨false,48239998513⟩,⟨false,48334025954⟩⟩, ⟨⟨true,4675902646⟩,⟨true,4663156841⟩⟩,
        ⟨⟨false,483273256⟩,⟨false,484942455⟩⟩, ⟨⟨true,49899453⟩,⟨true,49684740⟩⟩,
        ⟨⟨false,5326798⟩,⟨false,5354358⟩⟩, ⟨⟨true,568735⟩,⟨true,564947⟩⟩,
        ⟨⟨false,61704⟩,⟨false,62497⟩⟩, ⟨⟨true,6928⟩,⟨true,6497⟩⟩,
        ⟨⟨false,597⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩], [
        ⟨⟨false,6406075930914⟩,⟨false,6408450867688⟩⟩,
        ⟨⟨true,500741211802⟩,⟨true,500099391081⟩⟩,
        ⟨⟨false,48482574017⟩,⟨false,48576895665⟩⟩, ⟨⟨true,4700895607⟩,⟨true,4688097920⟩⟩,
        ⟨⟨false,485947412⟩,⟨false,487624409⟩⟩, ⟨⟨true,50184264⟩,⟨true,49968458⟩⟩,
        ⟨⟨false,5357846⟩,⟨false,5385567⟩⟩, ⟨⟨true,572109⟩,⟨true,568309⟩⟩,
        ⟨⟨false,62078⟩,⟨false,62871⟩⟩, ⟨⟨true,6973⟩,⟨true,6540⟩⟩,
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
        (hz : (⟨⟨false,528611359508⟩,⟨false,539183586698⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,528611359508⟩,⟨false,539183586698⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z77B0
