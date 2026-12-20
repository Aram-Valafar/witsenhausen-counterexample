import Discharge.CalEarly.P2Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z94B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z94D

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

private def midA : Iv := ⟨⟨false,14929930639261⟩,⟨false,14932010853001⟩⟩
private def halfA : Iv := ⟨⟨false,3802175572246⟩,⟨false,3802223764927⟩⟩
private def midB : Iv := ⟨⟨false,22749198200706⟩,⟨false,22751394924700⟩⟩
private def halfB : Iv := ⟨⟨false,4017091989193⟩,⟨false,4017160306777⟩⟩
private def midDiff : Iv := ⟨⟨true,7819384071701⟩,⟨true,7819267561442⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3894669553666⟩,⟨true,3894604611783⟩⟩,
    ⟨⟨false,129453760773⟩,⟨false,129454196425⟩⟩, ⟨⟨false,829920236⟩,⟨false,830018394⟩⟩,
    ⟨⟨true,15601218⟩,⟨true,15600182⟩⟩, ⟨⟨true,780862⟩,⟨true,780794⟩⟩,
    ⟨⟨false,14795⟩,⟨false,14801⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3894606943000⟩,⟨false,3894667254834⟩⟩,
    ⟨⟨false,132077251243⟩,⟨false,132078253541⟩⟩, ⟨⟨false,1182614093⟩,⟨false,1182712037⟩⟩,
    ⟨⟨true,13610431⟩,⟨true,13610286⟩⟩, ⟨⟨true,1050590⟩,⟨true,1050491⟩⟩,
    ⟨⟨false,10870⟩,⟨false,10874⟩⟩, ⟨⟨false,1369⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1189074421716⟩,⟨false,1189414718123⟩⟩, [
        ⟨⟨false,1182679020204⟩,⟨false,1183023642495⟩⟩,
        ⟨⟨true,122480531892⟩,⟨true,122366240275⟩⟩,
        ⟨⟨false,12740868401⟩,⟨false,12761517350⟩⟩, ⟨⟨true,1337887660⟩,⟨true,1334749109⟩⟩,
        ⟨⟨false,140659158⟩,⟨false,141098930⟩⟩, ⟨⟨true,14966034⟩,⟨true,14907180⟩⟩,
        ⟨⟨false,1588403⟩,⟨false,1596077⟩⟩, ⟨⟨true,171107⟩,⟨true,170103⟩⟩,
        ⟨⟨false,18291⟩,⟨false,18446⟩⟩, ⟨⟨true,2020⟩,⟨true,1955⟩⟩,
        ⟨⟨false,190⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩], [
        ⟨⟨false,1189074421716⟩,⟨false,1189414718123⟩⟩,
        ⟨⟨true,123150581311⟩,⟨true,123036249877⟩⟩,
        ⟨⟨false,12811477730⟩,⟨false,12832185780⟩⟩, ⟨⟨true,1345383518⟩,⟨true,1342232577⟩⟩,
        ⟨⟨false,141456575⟩,⟨false,141898350⟩⟩, ⟨⟨true,15051729⟩,⟨true,14992585⟩⟩,
        ⟨⟨false,1597594⟩,⟨false,1605312⟩⟩, ⟨⟨true,172109⟩,⟨true,171096⟩⟩,
        ⟨⟨false,18399⟩,⟨false,18553⟩⟩, ⟨⟨true,2030⟩,⟨true,1967⟩⟩,
        ⟨⟨false,191⟩,⟨false,241⟩⟩, ⟨⟨true,49⟩,⟨true,0⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2003102203459⟩,⟨false,2003623583337⟩⟩, [
        ⟨⟨false,1994407780169⟩,⟨false,1994935919894⟩⟩,
        ⟨⟨true,183176151571⟩,⟨true,182993770529⟩⟩,
        ⟨⟨false,17324867112⟩,⟨false,17355138766⟩⟩, ⟨⟨true,1689634263⟩,⟨true,1685390038⟩⟩,
        ⟨⟨false,167773862⟩,⟨false,168329845⟩⟩, ⟨⟨true,17095677⟩,⟨true,17025148⟩⟩,
        ⟨⟨false,1755365⟩,⟨false,1764201⟩⟩, ⟨⟨true,184507⟩,⟨true,183362⟩⟩,
        ⟨⟨false,19333⟩,⟨false,19541⟩⟩, ⟨⟨true,2130⟩,⟨true,2015⟩⟩,
        ⟨⟨false,176⟩,⟨false,274⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩], [
        ⟨⟨false,2003102203459⟩,⟨false,2003623583337⟩⟩,
        ⟨⟨true,184022064639⟩,⟨true,183839641489⟩⟩,
        ⟨⟨false,17409075940⟩,⟨false,17439422401⟩⟩, ⟨⟨true,1698194952⟩,⟨true,1693935811⟩⟩,
        ⟨⟨false,168655026⟩,⟨false,169213329⟩⟩, ⟨⟨true,17188062⟩,⟨true,17117211⟩⟩,
        ⟨⟨false,1765088⟩,⟨false,1773972⟩⟩, ⟨⟨true,185551⟩,⟨true,184396⟩⟩,
        ⟨⟨false,19444⟩,⟨false,19652⟩⟩, ⟨⟨true,2141⟩,⟨true,2027⟩⟩,
        ⟨⟨false,177⟩,⟨false,276⟩⟩, ⟨⟨true,81⟩,⟨false,16⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2544003031711⟩,⟨false,2544610583817⟩⟩, [
        ⟨⟨false,2534723434272⟩,⟨false,2535338780861⟩⟩,
        ⟨⟨true,207916271373⟩,⟨true,207693386338⟩⟩,
        ⟨⟨false,18491551552⟩,⟨false,18525662999⟩⟩, ⟨⟨true,1746645301⟩,⟨true,1742111535⟩⟩,
        ⟨⟨false,170600596⟩,⟨false,171176621⟩⟩, ⟨⟨true,17240858⟩,⟨true,17168967⟩⟩,
        ⟨⟨false,1762796⟩,⟨false,1771749⟩⟩, ⟨⟨true,184927⟩,⟨true,183729⟩⟩,
        ⟨⟨false,19333⟩,⟨false,19589⟩⟩, ⟨⟨true,2162⟩,⟨true,1999⟩⟩,
        ⟨⟨false,160⟩,⟨false,306⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩], [
        ⟨⟨false,2544003031711⟩,⟨false,2544610583817⟩⟩,
        ⟨⟨true,208790637473⟩,⟨true,208567706582⟩⟩,
        ⟨⟨false,18577178163⟩,⟨false,18611367472⟩⟩, ⟨⟨true,1755278446⟩,⟨true,1750729450⟩⟩,
        ⟨⟨false,171485495⟩,⟨false,172063868⟩⟩, ⟨⟨true,17333439⟩,⟨true,17261226⟩⟩,
        ⟨⟨false,1772528⟩,⟨false,1781531⟩⟩, ⟨⟨true,185972⟩,⟨true,184764⟩⟩,
        ⟨⟨false,19444⟩,⟨false,19700⟩⟩, ⟨⟨true,2173⟩,⟨true,2011⟩⟩,
        ⟨⟨false,161⟩,⟨false,308⟩⟩, ⟨⟨true,113⟩,⟨false,32⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2892857472861⟩,⟨false,2893498780845⟩⟩, [
        ⟨⟨false,2883517525242⟩,⟨false,2884166822305⟩⟩,
        ⟨⟨true,213710098335⟩,⟨true,213462877241⟩⟩,
        ⟨⟨false,18611538753⟩,⟨false,18646653411⟩⟩, ⟨⟨true,1749444402⟩,⟨true,1744875039⟩⟩,
        ⟨⟨false,170667922⟩,⟨false,171245207⟩⟩, ⟨⟨true,17242624⟩,⟨true,17170649⟩⟩,
        ⟨⟨false,1762819⟩,⟨false,1771822⟩⟩, ⟨⟨true,184959⟩,⟨true,183713⟩⟩,
        ⟨⟨false,19317⟩,⟨false,19621⟩⟩, ⟨⟨true,2194⟩,⟨true,1983⟩⟩,
        ⟨⟨false,144⟩,⟨false,338⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩], [
        ⟨⟨false,2892857472861⟩,⟨false,2893498780845⟩⟩,
        ⟨⟨true,214585856662⟩,⟨true,214338586970⟩⟩,
        ⟨⟨false,18697199219⟩,⟨false,18732391995⟩⟩, ⟨⟨true,1758078415⟩,⟨true,1753493807⟩⟩,
        ⟨⟨false,171552846⟩,⟨false,172132477⟩⟩, ⟨⟨true,17335205⟩,⟨true,17262909⟩⟩,
        ⟨⟨false,1772551⟩,⟨false,1781604⟩⟩, ⟨⟨true,186004⟩,⟨true,184748⟩⟩,
        ⟨⟨false,19428⟩,⟨false,19732⟩⟩, ⟨⟨true,2205⟩,⟨true,1995⟩⟩,
        ⟨⟨false,145⟩,⟨false,340⟩⟩, ⟨⟨true,145⟩,⟨false,48⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3111233381416⟩,⟨false,3111896660513⟩⟩, [
        ⟨⟨false,3101867705842⟩,⟨false,3102539104151⟩⟩,
        ⟨⟨true,210925234465⟩,⟨true,210663073414⟩⟩,
        ⟨⟨false,18662650536⟩,⟨false,18698181069⟩⟩, ⟨⟨true,1748372924⟩,⟨true,1743790334⟩⟩,
        ⟨⟨false,170692049⟩,⟨false,171269791⟩⟩, ⟨⟨true,17242074⟩,⟨true,17170042⟩⟩,
        ⟨⟨false,1762813⟩,⟨false,1771865⟩⟩, ⟨⟨true,184975⟩,⟨true,183681⟩⟩,
        ⟨⟨false,19301⟩,⟨false,19653⟩⟩, ⟨⟨true,2210⟩,⟨true,1951⟩⟩,
        ⟨⟨false,128⟩,⟨false,370⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩], [
        ⟨⟨false,3111233381416⟩,⟨false,3111896660513⟩⟩,
        ⟨⟨true,211800451997⟩,⟨true,211538245714⟩⟩,
        ⟨⟨false,18748323153⟩,⟨false,18783931863⟩⟩, ⟨⟨true,1757006647⟩,⟨true,1752408813⟩⟩,
        ⟨⟨false,171576980⟩,⟨false,172157068⟩⟩, ⟨⟨true,17334655⟩,⟨true,17262302⟩⟩,
        ⟨⟨false,1772545⟩,⟨false,1781647⟩⟩, ⟨⟨true,186020⟩,⟨true,184716⟩⟩,
        ⟨⟨false,19412⟩,⟨false,19764⟩⟩, ⟨⟨true,2221⟩,⟨true,1963⟩⟩,
        ⟨⟨false,129⟩,⟨false,372⟩⟩, ⟨⟨true,161⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3243910639622⟩,⟨false,3244598127774⟩⟩, [
        ⟨⟨false,3234421136646⟩,⟨false,3235117074066⟩⟩,
        ⟨⟨true,205317548305⟩,⟨true,205045979356⟩⟩,
        ⟨⟨false,18909482356⟩,⟨false,18945732366⟩⟩, ⟨⟨true,1737106286⟩,⟨true,1732474271⟩⟩,
        ⟨⟨false,171223102⟩,⟨false,171804157⟩⟩, ⟨⟨true,17216357⟩,⟨true,17144077⟩⟩,
        ⟨⟨false,1764069⟩,⟨false,1773178⟩⟩, ⟨⟨true,184935⟩,⟨true,183591⟩⟩,
        ⟨⟨false,19285⟩,⟨false,19685⟩⟩, ⟨⟨true,2226⟩,⟨true,1919⟩⟩,
        ⟨⟨false,112⟩,⟨false,402⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩], [
        ⟨⟨false,3243910639622⟩,⟨false,3244598127774⟩⟩,
        ⟨⟨true,206187112662⟩,⟨true,205915507036⟩⟩,
        ⟨⟨false,18995421558⟩,⟨false,19031749600⟩⟩, ⟨⟨true,1745727101⟩,⟨true,1741079799⟩⟩,
        ⟨⟨false,172108675⟩,⟨false,172692076⟩⟩, ⟨⟨true,17308904⟩,⟨true,17236309⟩⟩,
        ⟨⟨false,1773801⟩,⟨false,1782961⟩⟩, ⟨⟨true,185980⟩,⟨true,184626⟩⟩,
        ⟨⟨false,19396⟩,⟨false,19796⟩⟩, ⟨⟨true,2237⟩,⟨true,1931⟩⟩,
        ⟨⟨false,113⟩,⟨false,404⟩⟩, ⟨⟨true,177⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3322151954377⟩,⟨false,3322860230455⟩⟩, [
        ⟨⟨false,3312456491820⟩,⟨false,3313173534622⟩⟩,
        ⟨⟨true,199696121285⟩,⟨true,199418518334⟩⟩,
        ⟨⟨false,19320117880⟩,⟨false,19357156203⟩⟩, ⟨⟨true,1706694781⟩,⟨true,1701981755⟩⟩,
        ⟨⟨false,173505140⟩,⟨false,174094394⟩⟩, ⟨⟨true,17042974⟩,⟨true,16969860⟩⟩,
        ⟨⟨false,1777383⟩,⟨false,1786604⟩⟩, ⟨⟨true,183919⟩,⟨true,182525⟩⟩,
        ⟨⟨false,19344⟩,⟨false,19792⟩⟩, ⟨⟨true,2241⟩,⟨true,1886⟩⟩, ⟨⟨false,96⟩,⟨false,434⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩], [
        ⟨⟨false,3322151954377⟩,⟨false,3322860230455⟩⟩,
        ⟨⟨true,200550433205⟩,⟨true,200272802973⟩⟩,
        ⟨⟨false,19407201818⟩,⟨false,19444318183⟩⟩, ⟨⟨true,1715228601⟩,⟨true,1710500217⟩⟩,
        ⟨⟨false,174397402⟩,⟨false,174989013⟩⟩, ⟨⟨true,17135003⟩,⟨true,17061569⟩⟩,
        ⟨⟨false,1787155⟩,⟨false,1796427⟩⟩, ⟨⟨true,184963⟩,⟨true,183557⟩⟩,
        ⟨⟨false,19455⟩,⟨false,19903⟩⟩, ⟨⟨true,2252⟩,⟨true,1898⟩⟩, ⟨⟨false,97⟩,⟨false,436⟩⟩,
        ⟨⟨true,193⟩,⟨false,144⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3366936031490⟩,⟨false,3367659994797⟩⟩, [
        ⟨⟨false,3357006533755⟩,⟨false,3357739491088⟩⟩,
        ⟨⟨true,195154544213⟩,⟨true,194873033042⟩⟩,
        ⟨⟨false,19786353807⟩,⟨false,19824089393⟩⟩, ⟨⟨true,1658491874⟩,⟨true,1653678875⟩⟩,
        ⟨⟨false,178523548⟩,⟨false,179125940⟩⟩, ⟨⟨true,16516985⟩,⟨true,16442118⟩⟩,
        ⟨⟨false,1832865⟩,⟨false,1842337⟩⟩, ⟨⟨true,178048⟩,⟨true,176580⟩⟩,
        ⟨⟨false,19950⟩,⟨false,20450⟩⟩, ⟨⟨true,2197⟩,⟨true,1793⟩⟩, ⟨⟨false,81⟩,⟨false,467⟩⟩,
        ⟨⟨true,209⟩,⟨false,176⟩⟩], [
        ⟨⟨false,3366936031490⟩,⟨false,3367659994797⟩⟩,
        ⟨⟨true,195984660190⟩,⟨true,195703128789⟩⟩,
        ⟨⟨false,19875956882⟩,⟨false,19913771135⟩⟩, ⟨⟨true,1666761617⟩,⟨true,1661933068⟩⟩,
        ⟨⟨false,179443678⟩,⟨false,180048464⟩⟩, ⟨⟨true,16606054⟩,⟨true,16530859⟩⟩,
        ⟨⟨false,1842954⟩,⟨false,1852478⟩⟩, ⟨⟨true,179058⟩,⟨true,177579⟩⟩,
        ⟨⟨false,20066⟩,⟨false,20563⟩⟩, ⟨⟨true,2207⟩,⟨true,1804⟩⟩, ⟨⟨false,82⟩,⟨false,469⟩⟩,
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
    ⟨true, ⟨⟨false,3207009320292⟩,⟨false,3208388017614⟩⟩, [
        ⟨⟨false,3188918412752⟩,⟨false,3190303421459⟩⟩,
        ⟨⟨true,338344447146⟩,⟨true,337979947579⟩⟩,
        ⟨⟨false,36039061382⟩,⟨false,36102742020⟩⟩, ⟨⟨true,3875091004⟩,⟨true,3865427211⟩⟩,
        ⟨⟨false,416923885⟩,⟨false,418290549⟩⟩, ⟨⟨true,45395522⟩,⟨true,45210078⟩⟩,
        ⟨⟨false,4927304⟩,⟨false,4951827⟩⟩, ⟨⟨true,542772⟩,⟨true,539565⟩⟩,
        ⟨⟨false,59335⟩,⟨false,59777⟩⟩, ⟨⟨true,6625⟩,⟨true,6537⟩⟩,
        ⟨⟨false,702⟩,⟨false,759⟩⟩, ⟨⟨true,105⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3207009320292⟩,⟨false,3208388017614⟩⟩,
        ⟨⟨true,340285622662⟩,⟨true,339920377763⟩⟩,
        ⟨⟨false,36248362195⟩,⟨false,36312285507⟩⟩, ⟨⟨true,3897832606⟩,⟨true,3888123931⟩⟩,
        ⟨⟨false,419397612⟩,⟨false,420771301⟩⟩, ⟨⟨true,45667436⟩,⟨true,45480979⟩⟩,
        ⟨⟨false,4957105⟩,⟨false,4981767⟩⟩, ⟨⟨true,546084⟩,⟨true,542855⟩⟩,
        ⟨⟨false,59701⟩,⟨false,60147⟩⟩, ⟨⟨true,6667⟩,⟨true,6579⟩⟩,
        ⟨⟨false,707⟩,⟨false,763⟩⟩, ⟨⟨true,106⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4874504548866⟩,⟨false,4876481518788⟩⟩, [
        ⟨⟨false,4851429132295⟩,⟨false,4853415702486⟩⟩,
        ⟨⟨true,466300321387⟩,⟨true,465775196907⟩⟩,
        ⟨⟨false,45978128546⟩,⟨false,46063990459⟩⟩, ⟨⟨true,4659204325⟩,⟨true,4646972632⟩⟩,
        ⟨⟨false,479011242⟩,⟨false,480652293⟩⟩, ⟨⟨true,50402533⟩,⟨true,50189011⟩⟩,
        ⟨⟨false,5330002⟩,⟨false,5357351⟩⟩, ⟨⟨true,575887⟩,⟨true,572376⟩⟩,
        ⟨⟨false,62014⟩,⟨false,62518⟩⟩, ⟨⟨true,6877⟩,⟨true,6736⟩⟩,
        ⟨⟨false,699⟩,⟨false,804⟩⟩, ⟨⟨true,137⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4874504548866⟩,⟨false,4876481518788⟩⟩,
        ⟨⟨true,468633614618⟩,⟨true,468107587844⟩⟩,
        ⟨⟨false,46218568299⟩,⟨false,46304720622⟩⟩, ⟨⟨true,4684449954⟩,⟨true,4672166543⟩⟩,
        ⟨⟨false,481686961⟩,⟨false,483335844⟩⟩, ⟨⟨true,50691000⟩,⟨true,50476378⟩⟩,
        ⟨⟨false,5361157⟩,⟨false,5388651⟩⟩, ⟨⟨true,579312⟩,⟨true,575780⟩⟩,
        ⟨⟨false,62386⟩,⟨false,62898⟩⟩, ⟨⟨true,6919⟩,⟨true,6778⟩⟩,
        ⟨⟨false,704⟩,⟨false,808⟩⟩, ⟨⟨true,138⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5713143668749⟩,⟨false,5715362511592⟩⟩, [
        ⟨⟨false,5689091822876⟩,⟨false,5691321441551⟩⟩,
        ⟨⟨true,506137199655⟩,⟨true,505542383488⟩⟩,
        ⟨⟨false,47925246507⟩,⟨false,48017709133⟩⟩, ⟨⟨true,4757647539⟩,⟨true,4744907128⟩⟩,
        ⟨⟨false,484050933⟩,⟨false,485728135⟩⟩, ⟨⟨true,50669362⟩,⟨true,50453346⟩⟩,
        ⟨⟨false,5344073⟩,⟨false,5371618⟩⟩, ⟨⟨true,576680⟩,⟨true,573114⟩⟩,
        ⟨⟨false,62034⟩,⟨false,62586⟩⟩, ⟨⟨true,6909⟩,⟨true,6720⟩⟩,
        ⟨⟨false,683⟩,⟨false,836⟩⟩, ⟨⟨true,169⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5713143668749⟩,⟨false,5715362511592⟩⟩,
        ⟨⟨true,508519636416⟩,⟨true,507923886040⟩⟩,
        ⟨⟨false,48168213580⟩,⟨false,48260973280⟩⟩, ⟨⟨true,4783026372⟩,⟨true,4770233608⟩⟩,
        ⟨⟨false,486733714⟩,⟨false,488418803⟩⟩, ⟨⟨true,50958216⟩,⟨true,50741095⟩⟩,
        ⟨⟨false,5375251⟩,⟨false,5402939⟩⟩, ⟨⟨true,580107⟩,⟨true,576520⟩⟩,
        ⟨⟨false,62406⟩,⟨false,62966⟩⟩, ⟨⟨true,6951⟩,⟨true,6762⟩⟩,
        ⟨⟨false,688⟩,⟨false,840⟩⟩, ⟨⟨true,170⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6121116915271⟩,⟨false,6123425014078⟩⟩, [
        ⟨⟨false,6096985345400⟩,⟨false,6099304393430⟩⟩,
        ⟨⟨true,513429655693⟩,⟨true,512804679712⟩⟩,
        ⟨⟨false,48083843188⟩,⟨false,48177613336⟩⟩, ⟨⟨true,4761497770⟩,⟨true,4748708787⟩⟩,
        ⟨⟨false,484146921⟩,⟨false,485825894⟩⟩, ⟨⟨true,50671950⟩,⟨true,50455833⟩⟩,
        ⟨⟨false,5344120⟩,⟨false,5371713⟩⟩, ⟨⟨true,576712⟩,⟨true,573098⟩⟩,
        ⟨⟨false,62018⟩,⟨false,62618⟩⟩, ⟨⟨true,6941⟩,⟨true,6704⟩⟩,
        ⟨⟨false,667⟩,⟨false,868⟩⟩, ⟨⟨true,201⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6121116915271⟩,⟨false,6123425014078⟩⟩,
        ⟨⟨true,515814008403⟩,⟨true,515188092871⟩⟩,
        ⟨⟨false,48326858510⟩,⟨false,48420926126⟩⟩, ⟨⟨true,4786877883⟩,⟨true,4774036526⟩⟩,
        ⟨⟨false,486829738⟩,⟨false,488516595⟩⟩, ⟨⟨true,50960805⟩,⟨true,50743584⟩⟩,
        ⟨⟨false,5375298⟩,⟨false,5403034⟩⟩, ⟨⟨true,580139⟩,⟨true,576504⟩⟩,
        ⟨⟨false,62390⟩,⟨false,62998⟩⟩, ⟨⟨true,6983⟩,⟨true,6746⟩⟩,
        ⟨⟨false,672⟩,⟨false,872⟩⟩, ⟨⟨true,202⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6313080069900⟩,⟨false,6315431380121⟩⟩, [
        ⟨⟨false,6288927358389⟩,⟨false,6291289724944⟩⟩,
        ⟨⟨true,511113379521⟩,⟨true,510475129366⟩⟩,
        ⟨⟨false,48125851660⟩,⟨false,48219947266⟩⟩, ⟨⟨true,4760619557⟩,⟨true,4747820412⟩⟩,
        ⟨⟨false,484166743⟩,⟨false,485846075⟩⟩, ⟨⟨true,50671500⟩,⟨true,50455330⟩⟩,
        ⟨⟨false,5344112⟩,⟨false,5371753⟩⟩, ⟨⟨true,576729⟩,⟨true,573067⟩⟩,
        ⟨⟨false,62002⟩,⟨false,62650⟩⟩, ⟨⟨true,6958⟩,⟨true,6673⟩⟩,
        ⟨⟨false,651⟩,⟨false,900⟩⟩, ⟨⟨true,218⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6313080069900⟩,⟨false,6315431380121⟩⟩,
        ⟨⟨true,513497289258⟩,⟨true,512858102093⟩⟩,
        ⟨⟨false,48368876983⟩,⟨false,48463270059⟩⟩, ⟨⟨true,4785999435⟩,⟨true,4773147915⟩⟩,
        ⟨⟨false,486849566⟩,⟨false,488536782⟩⟩, ⟨⟨true,50960355⟩,⟨true,50743081⟩⟩,
        ⟨⟨false,5375290⟩,⟨false,5403074⟩⟩, ⟨⟨true,580156⟩,⟨true,576473⟩⟩,
        ⟨⟨false,62374⟩,⟨false,63030⟩⟩, ⟨⟨true,7000⟩,⟨true,6715⟩⟩,
        ⟨⟨false,656⟩,⟨false,904⟩⟩, ⟨⟨true,219⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6400443322190⟩,⟨false,6402823421205⟩⟩, [
        ⟨⟨false,6376209088572⟩,⟨false,6378600457124⟩⟩,
        ⟨⟨true,507423120546⟩,⟨true,506778842842⟩⟩,
        ⟨⟨false,48288358305⟩,⟨false,48382926125⟩⟩, ⟨⟨true,4753184333⟩,⟨true,4740355189⟩⟩,
        ⟨⟨false,484518715⟩,⟨false,486200061⟩⟩, ⟨⟨true,50654349⟩,⟨true,50438018⟩⟩,
        ⟨⟨false,5344949⟩,⟨false,5372643⟩⟩, ⟨⟨true,576709⟩,⟨true,572998⟩⟩,
        ⟨⟨false,61986⟩,⟨false,62682⟩⟩, ⟨⟨true,6974⟩,⟨true,6641⟩⟩,
        ⟨⟨false,635⟩,⟨false,932⟩⟩, ⟨⟨true,234⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6400443322190⟩,⟨false,6402823421205⟩⟩,
        ⟨⟨true,509803300773⟩,⟨true,509158090560⟩⟩,
        ⟨⟨false,48531560269⟩,⟨false,48626425474⟩⟩, ⟨⟨true,4778555599⟩,⟨true,4765674063⟩⟩,
        ⟨⟨false,487201970⟩,⟨false,488891198⟩⟩, ⟨⟨true,50943184⟩,⟨true,50725749⟩⟩,
        ⟨⟨false,5376128⟩,⟨false,5403965⟩⟩, ⟨⟨true,580136⟩,⟨true,576404⟩⟩,
        ⟨⟨false,62358⟩,⟨false,63062⟩⟩, ⟨⟨true,7016⟩,⟨true,6683⟩⟩,
        ⟨⟨false,640⟩,⟨false,936⟩⟩, ⟨⟨true,235⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6438901190916⟩,⟨false,6441298052850⟩⟩, [
        ⟨⟨false,6414563701730⟩,⟨false,6416971980035⟩⟩,
        ⟨⟨true,504632675886⟩,⟨true,503985542209⟩⟩,
        ⟨⟨false,48494236190⟩,⟨false,48589191041⟩⟩, ⟨⟨true,4737779332⟩,⟨true,4724909574⟩⟩,
        ⟨⟨false,485687334⟩,⟨false,487372590⟩⟩, ⟨⟨true,50564550⟩,⟨true,50347805⟩⟩,
        ⟨⟨false,5351916⟩,⟨false,5379690⟩⟩, ⟨⟨true,576181⟩,⟨true,572419⟩⟩,
        ⟨⟨false,62005⟩,⟨false,62749⟩⟩, ⟨⟨true,6990⟩,⟨true,6609⟩⟩,
        ⟨⟨false,619⟩,⟨false,964⟩⟩, ⟨⟨true,250⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6438901190916⟩,⟨false,6441298052850⟩⟩,
        ⟨⟨true,507005130087⟩,⟨true,506357068126⟩⟩,
        ⟨⟨false,48738024253⟩,⟨false,48833276615⟩⟩, ⟨⟨true,4763105545⟩,⟨true,4750183354⟩⟩,
        ⟨⟨false,488374094⟩,⟨false,490067242⟩⟩, ⟨⟨true,50853106⟩,⟨true,50635259⟩⟩,
        ⟨⟨false,5383118⟩,⟨false,5411033⟩⟩, ⟨⟨true,579605⟩,⟨true,575824⟩⟩,
        ⟨⟨false,62377⟩,⟨false,63129⟩⟩, ⟨⟨true,7032⟩,⟨true,6651⟩⟩,
        ⟨⟨false,624⟩,⟨false,968⟩⟩, ⟨⟨true,251⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6455276406694⟩,⟨false,6457682179179⟩⟩, [
        ⟨⟨false,6430850758882⟩,⟨false,6433268019402⟩⟩,
        ⟨⟨true,502947320342⟩,⟨true,502298618504⟩⟩,
        ⟨⟨false,48669866010⟩,⟨false,48765075135⟩⟩, ⟨⟨true,4719346638⟩,⟨true,4706439175⟩⟩,
        ⟨⟨false,487635725⟩,⟨false,489326055⟩⟩, ⟨⟨true,50357156⟩,⟨true,50139739⟩⟩,
        ⟨⟨false,5374124⟩,⟨false,5402024⟩⟩, ⟨⟨true,573807⟩,⟨true,569985⟩⟩,
        ⟨⟨false,62241⟩,⟨false,63034⟩⟩, ⟨⟨true,6986⟩,⟨true,6557⟩⟩,
        ⟨⟨false,603⟩,⟨false,996⟩⟩, ⟨⟨true,266⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6455276406694⟩,⟨false,6457682179179⟩⟩,
        ⟨⟨true,505310521244⟩,⟨true,504660894146⟩⟩,
        ⟨⟨false,48914632143⟩,⟨false,49010139145⟩⟩, ⟨⟨true,4744568730⟩,⟨true,4731608741⟩⟩,
        ⟨⟨false,490333648⟩,⟨false,492031882⟩⟩, ⟨⟨true,50644506⟩,⟨true,50425989⟩⟩,
        ⟨⟨false,5405461⟩,⟨false,5433497⟩⟩, ⟨⟨true,577218⟩,⟨true,573376⟩⟩,
        ⟨⟨false,62614⟩,⟨false,63416⟩⟩, ⟨⟨true,7028⟩,⟨true,6599⟩⟩,
        ⟨⟨false,608⟩,⟨false,1000⟩⟩, ⟨⟨true,267⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,898639311163⟩,⟨false,909211538353⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,898639311163⟩,⟨false,909211538353⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z94B1
