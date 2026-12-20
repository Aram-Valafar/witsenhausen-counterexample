import Discharge.CalEarly.P2Z98D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z98B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z98D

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

private def midA : Iv := ⟨⟨false,14944492660445⟩,⟨false,14946573055521⟩⟩
private def halfA : Iv := ⟨⟨false,3802513035712⟩,⟨false,3802561271613⟩⟩
private def midB : Iv := ⟨⟨false,22764575982789⟩,⟨false,22766772965451⟩⟩
private def halfB : Iv := ⟨⟨false,4017570286627⟩,⟨false,4017638638323⟩⟩
private def midDiff : Iv := ⟨⟨true,7820199909933⟩,⟨true,7820083322341⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3895091916885⟩,⟨true,3895026524436⟩⟩,
    ⟨⟨false,129456813152⟩,⟨false,129457249799⟩⟩, ⟨⟨false,830604159⟩,⟨false,830702335⟩⟩,
    ⟨⟨true,15594275⟩,⟨true,15593238⟩⟩, ⟨⟨true,781306⟩,⟨true,781238⟩⟩,
    ⟨⟨false,14783⟩,⟨false,14790⟩⟩, ⟨⟨false,825⟩,⟨false,829⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3895029078272⟩,⟨false,3895089395421⟩⟩,
    ⟨⟨false,132084269972⟩,⟨false,132085273354⟩⟩, ⟨⟨false,1183299710⟩,⟨false,1183397673⟩⟩,
    ⟨⟨true,13609722⟩,⟨true,13609574⟩⟩, ⟨⟨true,1051253⟩,⟨true,1051153⟩⟩,
    ⟨⟨false,10864⟩,⟨false,10869⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1191134155228⟩,⟨false,1191475276406⟩⟩, [
        ⟨⟨false,1184733979463⟩,⟨false,1185079480675⟩⟩,
        ⟨⟨true,122632467554⟩,⟨true,122517468483⟩⟩,
        ⟨⟨false,12750305641⟩,⟨false,12771084682⟩⟩, ⟨⟨true,1338242200⟩,⟨true,1335084994⟩⟩,
        ⟨⟨false,140626553⟩,⟨false,141068722⟩⟩, ⟨⟨true,14955736⟩,⟨true,14896592⟩⟩,
        ⟨⟨false,1586523⟩,⟨false,1594228⟩⟩, ⟨⟨true,170827⟩,⟨true,169821⟩⟩,
        ⟨⟨false,18253⟩,⟨false,18406⟩⟩, ⟨⟨true,2010⟩,⟨true,1952⟩⟩,
        ⟨⟨false,190⟩,⟨false,239⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1191134155228⟩,⟨false,1191475276406⟩⟩,
        ⟨⟨true,123302687098⟩,⟨true,123187650542⟩⟩,
        ⟨⟨false,12820899002⟩,⟨false,12841737201⟩⟩, ⟨⟨true,1345732824⟩,⟨true,1342563183⟩⟩,
        ⟨⟨false,141423027⟩,⟨false,141867213⟩⟩, ⟨⟨true,15041291⟩,⟨true,14981857⟩⟩,
        ⟨⟨false,1595694⟩,⟨false,1603444⟩⟩, ⟨⟨true,171825⟩,⟨true,170814⟩⟩,
        ⟨⟨false,18360⟩,⟨false,18516⟩⟩, ⟨⟨true,2025⟩,⟨true,1959⟩⟩,
        ⟨⟨false,191⟩,⟨false,240⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,2006178711619⟩,⟨false,2006701293943⟩⟩, [
        ⟨⟨false,1997479777238⟩,⟨false,1998009199096⟩⟩,
        ⟨⟨true,183362195497⟩,⟨true,183178676864⟩⟩,
        ⟨⟨false,17333733743⟩,⟨false,17364192473⟩⟩, ⟨⟨true,1689717957⟩,⟨true,1685449320⟩⟩,
        ⟨⟨false,167702218⟩,⟨false,168261118⟩⟩, ⟨⟨true,17081017⟩,⟨true,17010159⟩⟩,
        ⟨⟨false,1753030⟩,⟨false,1761907⟩⟩, ⟨⟨true,184184⟩,⟨true,183035⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19499⟩⟩, ⟨⟨true,2119⟩,⟨true,2012⟩⟩,
        ⟨⟨false,176⟩,⟨false,273⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,2006178711619⟩,⟨false,2006701293943⟩⟩,
        ⟨⟨true,184208140858⟩,⟨true,184024583287⟩⟩,
        ⟨⟨false,17417907155⟩,⟨false,17448440756⟩⟩, ⟨⟨true,1698271212⟩,⟨true,1693987621⟩⟩,
        ⟨⟨false,168582217⟩,⟨false,169143444⟩⟩, ⟨⟨true,17173243⟩,⟨true,17102061⟩⟩,
        ⟨⟨false,1762732⟩,⟨false,1771655⟩⟩, ⟨⟨true,185226⟩,⟨true,184071⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19611⟩⟩, ⟨⟨true,2134⟩,⟨true,2019⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2547491091294⟩,⟨false,2548100005837⟩⟩, [
        ⟨⟨false,2538207823059⟩,⟨false,2538824621108⟩⟩,
        ⟨⟨true,208093100039⟩,⟨true,207868819216⟩⟩,
        ⟨⟨false,18498720814⟩,⟨false,18533039045⟩⟩, ⟨⟨true,1746590109⟩,⟨true,1742030820⟩⟩,
        ⟨⟨false,170519230⟩,⟨false,171098228⟩⟩, ⟨⟨true,17225570⟩,⟨true,17153347⟩⟩,
        ⟨⟨false,1760420⟩,⟨false,1769417⟩⟩, ⟨⟨true,184602⟩,⟨true,183401⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19547⟩⟩, ⟨⟨true,2151⟩,⟨true,1996⟩⟩,
        ⟨⟨false,160⟩,⟨false,305⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2547491091294⟩,⟨false,2548100005837⟩⟩,
        ⟨⟨true,208967428524⟩,⟨true,208743105226⟩⟩,
        ⟨⟨false,18584307154⟩,⟨false,18618703310⟩⟩, ⟨⟨true,1755215502⟩,⟨true,1750640948⟩⟩,
        ⟨⟨false,171402945⟩,⟨false,171984291⟩⟩, ⟨⟨true,17317990⟩,⟨true,17245442⟩⟩,
        ⟨⟨false,1770132⟩,⟨false,1779177⟩⟩, ⟨⟨true,185644⟩,⟨true,184438⟩⟩,
        ⟨⟨false,19400⟩,⟨false,19659⟩⟩, ⟨⟨true,2166⟩,⟨true,2003⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2896438890541⟩,⟨false,2897081626951⟩⟩, [
        ⟨⟨false,2887095559247⟩,⟨false,2887746375217⟩⟩,
        ⟨⟨true,213870174753⟩,⟨true,213621405601⟩⟩,
        ⟨⟨false,18618131162⟩,⟨false,18653455194⟩⟩, ⟨⟨true,1749370944⟩,⟨true,1744776051⟩⟩,
        ⟨⟨false,170585991⟩,⟨false,171166245⟩⟩, ⟨⟨true,17227316⟩,⟨true,17155013⟩⟩,
        ⟨⟨false,1760443⟩,⟨false,1769489⟩⟩, ⟨⟨true,184634⟩,⟨true,183385⟩⟩,
        ⟨⟨false,19274⟩,⟨false,19579⟩⟩, ⟨⟨true,2183⟩,⟨true,1980⟩⟩,
        ⟨⟨false,144⟩,⟨false,337⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2896438890541⟩,⟨false,2897081626951⟩⟩,
        ⟨⟨true,214745886315⟩,⟨true,214497071974⟩⟩,
        ⟨⟨false,18703751076⟩,⟨false,18739153282⟩⟩, ⟨⟨true,1757997196⟩,⟨true,1753387026⟩⟩,
        ⟨⟨false,171469727⟩,⟨false,172052331⟩⟩, ⟨⟨true,17319736⟩,⟨true,17247109⟩⟩,
        ⟨⟨false,1770155⟩,⟨false,1779249⟩⟩, ⟨⟨true,185676⟩,⟨true,184422⟩⟩,
        ⟨⟨false,19384⟩,⟨false,19691⟩⟩, ⟨⟨true,2198⟩,⟨true,1987⟩⟩,
        ⟨⟨false,145⟩,⟨false,339⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3114764423554⟩,⟨false,3115429162555⟩⟩, [
        ⟨⟨false,3105395219800⟩,⟨false,3106068170425⟩⟩,
        ⟨⟨true,211074354634⟩,⟨true,210810557977⟩⟩,
        ⟨⟨false,18669528278⟩,⟨false,18705271565⟩⟩, ⟨⟨true,1748291496⟩,⟨true,1743683259⟩⟩,
        ⟨⟨false,170610342⟩,⟨false,171191058⟩⟩, ⟨⟨true,17226759⟩,⟨true,17154399⟩⟩,
        ⟨⟨false,1760438⟩,⟨false,1769532⟩⟩, ⟨⟨true,184650⟩,⟨true,183353⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19611⟩⟩, ⟨⟨true,2199⟩,⟨true,1948⟩⟩,
        ⟨⟨false,128⟩,⟨false,369⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3114764423554⟩,⟨false,3115429162555⟩⟩,
        ⟨⟨true,211949521377⟩,⟨true,211685682916⟩⟩,
        ⟨⟨false,18755160454⟩,⟨false,18790981977⟩⟩, ⟨⟨true,1756917461⟩,⟨true,1752293942⟩⟩,
        ⟨⟨false,171494085⟩,⟨false,172077151⟩⟩, ⟨⟨true,17319179⟩,⟨true,17246495⟩⟩,
        ⟨⟨false,1770150⟩,⟨false,1779292⟩⟩, ⟨⟨true,185692⟩,⟨true,184390⟩⟩,
        ⟨⟨false,19368⟩,⟨false,19723⟩⟩, ⟨⟨true,2214⟩,⟨true,1955⟩⟩,
        ⟨⟨false,129⟩,⟨false,371⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3247344293299⟩,⟨false,3248033250459⟩⟩, [
        ⟨⟨false,3237851047478⟩,⟨false,3238548548850⟩⟩,
        ⟨⟨true,205463649565⟩,⟨true,205190396588⟩⟩,
        ⟨⟨false,18916783824⟩,⟨false,18953251698⟩⟩, ⟨⟨true,1736993112⟩,⟨true,1732335074⟩⟩,
        ⟨⟨false,171143446⟩,⟨false,171727499⟩⟩, ⟨⟨true,17200915⟩,⟨true,17128309⟩⟩,
        ⟨⟨false,1761701⟩,⟨false,1770852⟩⟩, ⟨⟨true,184609⟩,⟨true,183263⟩⟩,
        ⟨⟨false,19242⟩,⟨false,19643⟩⟩, ⟨⟨true,2215⟩,⟨true,1916⟩⟩,
        ⟨⟨false,112⟩,⟨false,401⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3247344293299⟩,⟨false,3248033250459⟩⟩,
        ⟨⟨true,206333147124⟩,⟨true,206059860958⟩⟩,
        ⟨⟨false,19002683613⟩,⟨false,19039229584⟩⟩, ⟨⟨true,1745606107⟩,⟨true,1740932743⟩⟩,
        ⟨⟨false,172027832⟩,⟨false,172614239⟩⟩, ⟨⟨true,17293305⟩,⟨true,17220375⟩⟩,
        ⟨⟨false,1771414⟩,⟨false,1780613⟩⟩, ⟨⟨true,185650⟩,⟨true,184300⟩⟩,
        ⟨⟨false,19352⟩,⟨false,19755⟩⟩, ⟨⟨true,2230⟩,⟨true,1923⟩⟩,
        ⟨⟨false,113⟩,⟨false,403⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3325488401696⟩,⟨false,3326198139629⟩⟩, [
        ⟨⟨false,3315789140855⟩,⟨false,3316507742595⟩⟩,
        ⟨⟨true,199844946344⟩,⟨true,199565634125⟩⟩,
        ⟨⟨false,19327524919⟩,⟨false,19364785487⟩⟩, ⟨⟨true,1706551803⟩,⟨true,1701812213⟩⟩,
        ⟨⟨false,173429335⟩,⟨false,174021639⟩⟩, ⟨⟨true,17027123⟩,⟨true,16953672⟩⟩,
        ⟨⟨false,1775055⟩,⟨false,1784320⟩⟩, ⟨⟨true,183592⟩,⟨true,182194⟩⟩,
        ⟨⟨false,19301⟩,⟨false,19750⟩⟩, ⟨⟨true,2230⟩,⟨true,1883⟩⟩, ⟨⟨false,96⟩,⟨false,433⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3325488401696⟩,⟨false,3326198139629⟩⟩,
        ⟨⟨true,200699176337⟩,⟨true,200419840402⟩⟩,
        ⟨⟨false,19414571388⟩,⟨false,19451910061⟩⟩, ⟨⟨true,1715077590⟩,⟨true,1710322610⟩⟩,
        ⟨⟨false,174320428⟩,⟨false,174915107⟩⟩, ⟨⟨true,17118990⟩,⟨true,17045215⟩⟩,
        ⟨⟨false,1784812⟩,⟨false,1794121⟩⟩, ⟨⟨true,184631⟩,⟨true,183226⟩⟩,
        ⟨⟨false,19411⟩,⟨false,19862⟩⟩, ⟨⟨true,2245⟩,⟨true,1890⟩⟩, ⟨⟨false,97⟩,⟨false,435⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3370193848080⟩,⟨false,3370919258049⟩⟩, [
        ⟨⟨false,3360260706536⟩,⟨false,3360995209153⟩⟩,
        ⟨⟨true,195308874915⟩,⟨true,195025642240⟩⟩,
        ⟨⟨false,19793448348⟩,⟨false,19831409186⟩⟩, ⟨⟨true,1658355410⟩,⟨true,1653515321⟩⟩,
        ⟨⟨false,178449721⟩,⟨false,179055239⟩⟩, ⟨⟨true,16500649⟩,⟨true,16425437⟩⟩,
        ⟨⟨false,1830616⟩,⟨false,1840136⟩⟩, ⟨⟨true,177710⟩,⟨true,176240⟩⟩,
        ⟨⟨false,19909⟩,⟨false,20410⟩⟩, ⟨⟨true,2185⟩,⟨true,1790⟩⟩, ⟨⟨false,81⟩,⟨false,466⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3370193848080⟩,⟨false,3370919258049⟩⟩,
        ⟨⟨true,196138911988⟩,⟨true,195855662733⟩⟩,
        ⟨⟨false,19883014971⟩,⟨false,19921054542⟩⟩, ⟨⟨true,1666616871⟩,⟨true,1661761206⟩⟩,
        ⟨⟨false,179368720⟩,⟨false,179976650⟩⟩, ⟨⟨true,16589555⟩,⟨true,16514009⟩⟩,
        ⟨⟨false,1840691⟩,⟨false,1850253⟩⟩, ⟨⟨true,178716⟩,⟨true,177236⟩⟩,
        ⟨⟨false,20023⟩,⟨false,20524⟩⟩, ⟨⟨true,2200⟩,⟨true,1795⟩⟩, ⟨⟨false,82⟩,⟨false,468⟩⟩,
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
    ⟨true, ⟨⟨false,3213702009454⟩,⟨false,3215084748550⟩⟩, [
        ⟨⟨false,3195552497438⟩,⟨false,3196941552552⟩⟩,
        ⟨⟨true,339245087414⟩,⟨true,338879564020⟩⟩,
        ⟨⟨false,36155707182⟩,⟨false,36219590669⟩⟩, ⟨⟨true,3889835741⟩,⟨true,3880136649⟩⟩,
        ⟨⟨false,418745153⟩,⟨false,420117481⟩⟩, ⟨⟨true,45619084⟩,⟨true,45432785⟩⟩,
        ⟨⟨false,4954299⟩,⟨false,4978950⟩⟩, ⟨⟨true,546044⟩,⟨true,542815⟩⟩,
        ⟨⟨false,59725⟩,⟨false,60171⟩⟩, ⟨⟨true,6673⟩,⟨true,6582⟩⟩,
        ⟨⟨false,708⟩,⟨false,764⟩⟩, ⟨⟨true,107⟩,⟨true,56⟩⟩], [
        ⟨⟨false,3213702009454⟩,⟨false,3215084748550⟩⟩,
        ⟨⟨true,341193656405⟩,⟨true,340827383728⟩⟩,
        ⟨⟨false,36365922882⟩,⟨false,36430050148⟩⟩, ⟨⟨true,3912689429⟩,⟨true,3902945238⟩⟩,
        ⟨⟨false,421232438⟩,⟨false,422611831⟩⟩, ⟨⟨true,45892641⟩,⟨true,45705317⟩⟩,
        ⟨⟨false,4984293⟩,⟨false,5009087⟩⟩, ⟨⟨true,549378⟩,⟨true,546132⟩⟩,
        ⟨⟨false,60093⟩,⟨false,60540⟩⟩, ⟨⟨true,6716⟩,⟨true,6624⟩⟩,
        ⟨⟨false,714⟩,⟨false,768⟩⟩, ⟨⟨true,108⟩,⟨true,57⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4883716219865⟩,⟨false,4885698714177⟩⟩, [
        ⟨⟨false,4860566925807⟩,⟨false,4862559029125⟩⟩,
        ⟨⟨true,467494341844⟩,⟨true,466967840852⟩⟩,
        ⟨⟨false,46125214837⟩,⟨false,46211340626⟩⟩, ⟨⟨true,4676940848⟩,⟨true,4664665124⟩⟩,
        ⟨⟨false,481115459⟩,⟨false,482763287⟩⟩, ⟨⟨true,50652547⟩,⟨true,50438034⟩⟩,
        ⟨⟨false,5359418⟩,⟨false,5386907⟩⟩, ⟨⟨true,579383⟩,⟨true,575846⟩⟩,
        ⟨⟨false,62420⟩,⟨false,62932⟩⟩, ⟨⟨true,6926⟩,⟨true,6784⟩⟩,
        ⟨⟨false,705⟩,⟨false,809⟩⟩, ⟨⟨true,139⟩,⟨true,40⟩⟩], [
        ⟨⟨false,4883716219865⟩,⟨false,4885698714177⟩⟩,
        ⟨⟨true,469836525952⟩,⟨true,469309117929⟩⟩,
        ⟨⟨false,46366711430⟩,⟨false,46453128945⟩⟩, ⟨⟨true,4702311803⟩,⟨true,4689984101⟩⟩,
        ⟨⟨false,483805945⟩,⟨false,485461654⟩⟩, ⟨⟨true,50942771⟩,⟨true,50727143⟩⟩,
        ⟨⟨false,5390774⟩,⟨false,5418414⟩⟩, ⟨⟨true,582829⟩,⟨true,579277⟩⟩,
        ⟨⟨false,62797⟩,⟨false,63311⟩⟩, ⟨⟨true,6969⟩,⟨true,6827⟩⟩,
        ⟨⟨false,711⟩,⟨false,813⟩⟩, ⟨⟨true,140⟩,⟨true,41⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5723132588737⟩,⟨false,5725357458084⟩⟩, [
        ⟨⟨false,5699003599510⟩,⟨false,5701239255366⟩⟩,
        ⟨⟨true,507417672883⟩,⟨true,506821373046⟩⟩,
        ⟨⟨false,48078847347⟩,⟨false,48171590362⟩⟩, ⟨⟨true,4775822961⟩,⟨true,4763036725⟩⟩,
        ⟨⟨false,486183063⟩,⟨false,487867207⟩⟩, ⟨⟨true,50921133⟩,⟨true,50704110⟩⟩,
        ⟨⟨false,5373599⟩,⟨false,5401281⟩⟩, ⟨⟨true,580183⟩,⟨true,576591⟩⟩,
        ⟨⟨false,62440⟩,⟨false,63000⟩⟩, ⟨⟨true,6958⟩,⟨true,6768⟩⟩,
        ⟨⟨false,689⟩,⟨false,841⟩⟩, ⟨⟨true,171⟩,⟨true,24⟩⟩], [
        ⟨⟨false,5723132588737⟩,⟨false,5725357458084⟩⟩,
        ⟨⟨true,509809219807⟩,⟨true,509211980892⟩⟩,
        ⟨⟨false,48322885252⟩,⟨false,48415926692⟩⟩, ⟨⟨true,4801327996⟩,⟨true,4788489144⟩⟩,
        ⟨⟨false,488880669⟩,⟨false,490572746⟩⟩, ⟨⟨true,51211745⟩,⟨true,50993606⟩⟩,
        ⟨⟨false,5404974⟩,⟨false,5432811⟩⟩, ⟨⟨true,583630⟩,⟨true,580024⟩⟩,
        ⟨⟨false,62817⟩,⟨false,63379⟩⟩, ⟨⟨true,7001⟩,⟨true,6811⟩⟩,
        ⟨⟨false,695⟩,⟨false,845⟩⟩, ⟨⟨true,172⟩,⟨true,25⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6131242664213⟩,⟨false,6133556948426⟩⟩, [
        ⟨⟨false,6107033501708⟩,⟨false,6109358746707⟩⟩,
        ⟨⟨true,514736150803⟩,⟨true,514109666176⟩⟩,
        ⟨⟨false,48238339337⟩,⟨false,48332394155⟩⟩, ⟨⟨true,4779702316⟩,⟨true,4766867250⟩⟩,
        ⟨⟨false,486279968⟩,⟨false,487965895⟩⟩, ⟨⟨true,50923749⟩,⟨true,50706628⟩⟩,
        ⟨⟨false,5373646⟩,⟨false,5401378⟩⟩, ⟨⟨true,580215⟩,⟨true,576575⟩⟩,
        ⟨⟨false,62424⟩,⟨false,63032⟩⟩, ⟨⟨true,6990⟩,⟨true,6752⟩⟩,
        ⟨⟨false,673⟩,⟨false,873⟩⟩, ⟨⟨true,203⟩,⟨true,8⟩⟩], [
        ⟨⟨false,6131242664213⟩,⟨false,6133556948426⟩⟩,
        ⟨⟨true,517129628191⟩,⟨true,516502199117⟩⟩,
        ⟨⟨false,48482425952⟩,⟨false,48576779584⟩⟩, ⟨⟨true,4805208641⟩,⟨true,4792320943⟩⟩,
        ⟨⟨false,488977605⟩,⟨false,490671469⟩⟩, ⟨⟨true,51214361⟩,⟨true,50996124⟩⟩,
        ⟨⟨false,5405021⟩,⟨false,5432908⟩⟩, ⟨⟨true,583662⟩,⟨true,580008⟩⟩,
        ⟨⟨false,62801⟩,⟨false,63411⟩⟩, ⟨⟨true,7033⟩,⟨true,6795⟩⟩,
        ⟨⟨false,679⟩,⟨false,877⟩⟩, ⟨⟨true,204⟩,⟨true,9⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6323155219055⟩,⟨false,6325512764994⟩⟩, [
        ⟨⟨false,6298925050587⟩,⟨false,6301293663798⟩⟩,
        ⟨⟨true,512431274561⟩,⟨true,511791514831⟩⟩,
        ⟨⟨false,48280077553⟩,⟨false,48374456969⟩⟩, ⟨⟨true,4778831338⟩,⟨true,4765986164⟩⟩,
        ⟨⟨false,486299592⟩,⟨false,487985875⟩⟩, ⟨⟨true,50923303⟩,⟨true,50706131⟩⟩,
        ⟨⟨false,5373637⟩,⟨false,5401418⟩⟩, ⟨⟨true,580232⟩,⟨true,576544⟩⟩,
        ⟨⟨false,62408⟩,⟨false,63064⟩⟩, ⟨⟨true,7007⟩,⟨true,6721⟩⟩,
        ⟨⟨false,657⟩,⟨false,905⟩⟩, ⟨⟨true,220⟩,⟨false,23⟩⟩], [
        ⟨⟨false,6323155219055⟩,⟨false,6325512764994⟩⟩,
        ⟨⟨true,514824312615⟩,⟨true,514183610966⟩⟩,
        ⟨⟨false,48524174067⟩,⟨false,48618852301⟩⟩, ⟨⟨true,4804337428⟩,⟨true,4791439621⟩⟩,
        ⟨⟨false,488997234⟩,⟨false,490691454⟩⟩, ⟨⟨true,51213915⟩,⟨true,50995626⟩⟩,
        ⟨⟨false,5405012⟩,⟨false,5432948⟩⟩, ⟨⟨true,583679⟩,⟨true,579977⟩⟩,
        ⟨⟨false,62785⟩,⟨false,63443⟩⟩, ⟨⟨true,7050⟩,⟨true,6764⟩⟩,
        ⟨⟨false,663⟩,⟨false,909⟩⟩, ⟨⟨true,221⟩,⟨false,22⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6410442453478⟩,⟨false,6412828795699⟩⟩, [
        ⟨⟨false,6386131034741⟩,⟨false,6388528657020⟩⟩,
        ⟨⟨true,508748972349⟩,⟨true,508103189281⟩⟩,
        ⟨⟨false,48442041909⟩,⟨false,48536892565⟩⟩, ⟨⟨true,4771429019⟩,⟨true,4758553938⟩⟩,
        ⟨⟨false,486649652⟩,⟨false,488337935⟩⟩, ⟨⟨true,50906261⟩,⟨true,50688934⟩⟩,
        ⟨⟨false,5374464⟩,⟨false,5402303⟩⟩, ⟨⟨true,580213⟩,⟨true,576476⟩⟩,
        ⟨⟨false,62392⟩,⟨false,63096⟩⟩, ⟨⟨true,7023⟩,⟨true,6689⟩⟩,
        ⟨⟨false,641⟩,⟨false,937⟩⟩, ⟨⟨true,236⟩,⟨false,55⟩⟩], [
        ⟨⟨false,6410442453478⟩,⟨false,6412828795699⟩⟩,
        ⟨⟨true,511138297390⟩,⟨true,510491576888⟩⟩,
        ⟨⟨false,48686314101⟩,⟨false,48781463491⟩⟩, ⟨⟨true,4796926553⟩,⟨true,4783998821⟩⟩,
        ⟨⟨false,489347719⟩,⟨false,491043942⟩⟩, ⟨⟨true,51196853⟩,⟨true,50978404⟩⟩,
        ⟨⟨false,5405839⟩,⟨false,5433833⟩⟩, ⟨⟨true,583660⟩,⟨true,579909⟩⟩,
        ⟨⟨false,62769⟩,⟨false,63475⟩⟩, ⟨⟨true,7066⟩,⟨true,6732⟩⟩,
        ⟨⟨false,647⟩,⟨false,941⟩⟩, ⟨⟨true,237⟩,⟨false,54⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6448843242653⟩,⟨false,6451246339239⟩⟩, [
        ⟨⟨false,6424428868217⟩,⟨false,6426843391416⟩⟩,
        ⟨⟨true,505964674780⟩,⟨true,505316039822⟩⟩,
        ⟨⟨false,48647321977⟩,⟨false,48742558857⟩⟩, ⟨⟨true,4756079215⟩,⟨true,4743163630⟩⟩,
        ⟨⟨false,487813313⟩,⟨false,489505495⟩⟩, ⟨⟨true,50816898⟩,⟨true,50599157⟩⟩,
        ⟨⟨false,5381393⟩,⟨false,5409312⟩⟩, ⟨⟨true,579690⟩,⟨true,575901⟩⟩,
        ⟨⟨false,62411⟩,⟨false,63163⟩⟩, ⟨⟨true,7039⟩,⟨true,6657⟩⟩,
        ⟨⟨false,625⟩,⟨false,969⟩⟩, ⟨⟨true,252⟩,⟨false,87⟩⟩], [
        ⟨⟨false,6448843242653⟩,⟨false,6451246339239⟩⟩,
        ⟨⟨true,508346301484⟩,⟨true,507696733306⟩⟩,
        ⟨⟨false,48892177788⟩,⟨false,48987713519⟩⟩, ⟨⟨true,4781531913⟩,⟨true,4768563643⟩⟩,
        ⟨⟨false,490514870⟩,⟨false,492214994⟩⟩, ⟨⟨true,51107217⟩,⟨true,50888354⟩⟩,
        ⟨⟨false,5412791⟩,⟨false,5440865⟩⟩, ⟨⟨true,583136⟩,⟨true,579332⟩⟩,
        ⟨⟨false,62788⟩,⟨false,63542⟩⟩, ⟨⟨true,7082⟩,⟨true,6700⟩⟩,
        ⟨⟨false,631⟩,⟨false,973⟩⟩, ⟨⟨true,253⟩,⟨false,86⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6465183975495⟩,⟨false,6467595971695⟩⟩, [
        ⟨⟨false,6440681713186⟩,⟨false,6443105207481⟩⟩,
        ⟨⟨true,504283682224⟩,⟨true,503633482157⟩⟩,
        ⟨⟨false,48822412747⟩,⟨false,48917903256⟩⟩, ⟨⟨true,4737711807⟩,⟨true,4724758630⟩⟩,
        ⟨⟨false,489753899⟩,⟨false,491451138⟩⟩, ⟨⟨true,50610427⟩,⟨true,50392021⟩⟩,
        ⟨⟨false,5403494⟩,⟨false,5431536⟩⟩, ⟨⟨true,577327⟩,⟨true,573481⟩⟩,
        ⟨⟨false,62646⟩,⟨false,63447⟩⟩, ⟨⟨true,7035⟩,⟨true,6605⟩⟩,
        ⟨⟨false,609⟩,⟨false,1001⟩⟩, ⟨⟨true,268⟩,⟨false,119⟩⟩], [
        ⟨⟨false,6465183975495⟩,⟨false,6467595971695⟩⟩,
        ⟨⟨true,506656088420⟩,⟨true,506004958151⟩⟩,
        ⟨⟨false,49068242704⟩,⟨false,49164032439⟩⟩, ⟨⟨true,4763060850⟩,⟨true,4750054898⟩⟩,
        ⟨⟨false,492466561⟩,⟨false,494171756⟩⟩, ⟨⟨true,50899551⟩,⟨true,50680017⟩⟩,
        ⟨⟨false,5435020⟩,⟨false,5463217⟩⟩, ⟨⟨true,580761⟩,⟨true,576897⟩⟩,
        ⟨⟨false,63024⟩,⟨false,63826⟩⟩, ⟨⟨true,7078⟩,⟨true,6648⟩⟩,
        ⟨⟨false,615⟩,⟨false,1005⟩⟩, ⟨⟨true,269⟩,⟨false,118⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,972644901494⟩,⟨false,983217128684⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,972644901494⟩,⟨false,983217128684⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z98B0
