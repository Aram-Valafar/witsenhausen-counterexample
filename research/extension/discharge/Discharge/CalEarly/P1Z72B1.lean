import Discharge.CalEarly.P1Z72D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z72B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z72D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7437169386641⟩,⟨false,7438800308568⟩⟩
private def halfA : Iv := ⟨⟨false,3668107768584⟩,⟨false,3668127684940⟩⟩
private def midB : Iv := ⟨⟨false,14906920025633⟩,⟨false,14908609964520⟩⟩
private def halfB : Iv := ⟨⟨false,3801642870401⟩,⟨false,3801681971015⟩⟩
private def midDiff : Iv := ⟨⟨true,7469809655953⟩,⟨true,7469750638988⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710590077930⟩,⟨true,3710556485008⟩⟩,
    ⟨⟨false,128647737370⟩,⟨false,128647783722⟩⟩, ⟨⟨false,446208844⟩,⟨false,446300928⟩⟩,
    ⟨⟨true,20131961⟩,⟨true,20130939⟩⟩, ⟨⟨true,493894⟩,⟨true,493803⟩⟩,
    ⟨⟨false,23571⟩,⟨false,23578⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710557365392⟩,⟨false,3710589211369⟩⟩,
    ⟨⟨false,129448951131⟩,⟨false,129449303809⟩⟩, ⟨⟨false,828839183⟩,⟨false,828918914⟩⟩,
    ⟨⟨true,15612209⟩,⟨true,15611366⟩⟩, ⟨⟨true,780150⟩,⟨true,780093⟩⟩,
    ⟨⟨false,14814⟩,⟨false,14819⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,953331349340⟩,⟨false,953489073227⟩⟩, [
        ⟨⟨false,949425486767⟩,⟨false,949586990255⟩⟩,
        ⟨⟨true,84571592996⟩,⟨true,84519748133⟩⟩, ⟨⟨false,7784752068⟩,⟨false,7795021085⟩⟩,
        ⟨⟨true,740638665⟩,⟨true,738987066⟩⟩, ⟨⟨false,71995358⟩,⟨false,72236297⟩⟩,
        ⟨⟨true,7202623⟩,⟨true,7169255⟩⟩, ⟨⟨false,727016⟩,⟨false,731521⟩⟩,
        ⟨⟨true,75455⟩,⟨true,74828⟩⟩, ⟨⟨false,7789⟩,⟨false,7896⟩⟩, ⟨⟨true,854⟩,⟨true,803⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,953331349340⟩,⟨false,953489073227⟩⟩,
        ⟨⟨true,84942557259⟩,⟨true,84890396235⟩⟩, ⟨⟨false,7820866564⟩,⟨false,7831205046⟩⟩,
        ⟨⟨true,744246745⟩,⟨true,742583744⟩⟩, ⟨⟨false,72360137⟩,⟨false,72602749⟩⟩,
        ⟨⟨true,7240418⟩,⟨true,7206812⟩⟩, ⟨⟨false,730930⟩,⟨false,735468⟩⟩,
        ⟨⟨true,75869⟩,⟨true,75242⟩⟩, ⟨⟨false,7830⟩,⟨false,7940⟩⟩, ⟨⟨true,858⟩,⟨true,808⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1633993828985⟩,⟨false,1634198714813⟩⟩, [
        ⟨⟨false,1629655308758⟩,⟨false,1629863577730⟩⟩,
        ⟨⟨true,106023249293⟩,⟨true,105938609361⟩⟩, ⟨⟨false,8648218607⟩,⟨false,8662056674⟩⟩,
        ⟨⟨true,779562324⟩,⟨true,777635228⟩⟩, ⟨⟨false,73827647⟩,⟨false,74088685⟩⟩,
        ⟨⟨true,7294155⟩,⟨true,7259337⟩⟩, ⟨⟨false,731543⟩,⟨false,736182⟩⟩,
        ⟨⟨true,75719⟩,⟨true,75043⟩⟩, ⟨⟨false,7782⟩,⟨false,7937⟩⟩, ⟨⟨true,886⟩,⟨true,787⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1633993828985⟩,⟨false,1634198714813⟩⟩,
        ⟨⟨true,106413654918⟩,⟨true,106328624703⟩⟩, ⟨⟨false,8685251448⟩,⟨false,8699165772⟩⟩,
        ⟨⟨true,783216104⟩,⟨true,781277070⟩⟩, ⟨⟨false,74194703⟩,⟨false,74457456⟩⟩,
        ⟨⟨true,7332071⟩,⟨true,7297010⟩⟩, ⟨⟨false,735462⟩,⟨false,740135⟩⟩,
        ⟨⟨true,76133⟩,⟨true,75457⟩⟩, ⟨⟨false,7823⟩,⟨false,7981⟩⟩, ⟨⟨true,890⟩,⟨true,792⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2069203666391⟩,⟨false,2069449822267⟩⟩, [
        ⟨⟨false,2064651602001⟩,⟨false,2064901237089⟩⟩,
        ⟨⟨true,94528180219⟩,⟨true,94421472564⟩⟩, ⟨⟨false,9074334204⟩,⟨false,9089511022⟩⟩,
        ⟨⟨true,761481551⟩,⟨true,759451042⟩⟩, ⟨⟨false,74652898⟩,⟨false,74921508⟩⟩,
        ⟨⟨true,7254757⟩,⟨true,7219370⟩⟩, ⟨⟨false,733467⟩,⟨false,738180⟩⟩,
        ⟨⟨true,75641⟩,⟨true,74917⟩⟩, ⟨⟨false,7769⟩,⟨false,7972⟩⟩, ⟨⟨true,902⟩,⟨true,755⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2069203666391⟩,⟨false,2069449822267⟩⟩,
        ⟨⟨true,94909497108⟩,⟨true,94802434250⟩⟩, ⟨⟨false,9111780848⟩,⟨false,9127035844⟩⟩,
        ⟨⟨true,765115558⟩,⟨true,763072951⟩⟩, ⟨⟨false,75020928⟩,⟨false,75291268⟩⟩,
        ⟨⟨true,7292626⟩,⟨true,7256992⟩⟩, ⟨⟨false,737387⟩,⟨false,742136⟩⟩,
        ⟨⟨true,76055⟩,⟨true,75331⟩⟩, ⟨⟨false,7810⟩,⟨false,8016⟩⟩, ⟨⟨true,906⟩,⟨true,760⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2318400948309⟩,⟨false,2318706345714⟩⟩, [
        ⟨⟨false,2312918925534⟩,⟨false,2313228463214⟩⟩,
        ⟨⟨true,73483309669⟩,⟨true,73361458711⟩⟩, ⟨⟨false,10928619212⟩,⟨false,10945731091⟩⟩,
        ⟨⟨true,592127840⟩,⟨true,589853225⟩⟩, ⟨⟨false,90621755⟩,⟨false,90927451⟩⟩,
        ⟨⟨true,5706605⟩,⟨true,5665875⟩⟩, ⟨⟨false,887119⟩,⟨false,892597⟩⟩,
        ⟨⟨true,60101⟩,⟨true,59247⟩⟩, ⟨⟨false,9352⟩,⟨false,9606⟩⟩, ⟨⟨true,760⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2318400948309⟩,⟨false,2318706345714⟩⟩,
        ⟨⟨true,73779678331⟩,⟨true,73657504535⟩⟩, ⟨⟨false,10974081176⟩,⟨false,10991266567⟩⟩,
        ⟨⟨true,594984886⟩,⟨true,592697362⟩⟩, ⟨⟨false,91066900⟩,⟨false,91374536⟩⟩,
        ⟨⟨true,5736662⟩,⟨true,5695656⟩⟩, ⟨⟨false,891842⟩,⟨false,897361⟩⟩,
        ⟨⟨true,60433⟩,⟨true,59579⟩⟩, ⟨⟨false,9400⟩,⟨false,9658⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1998030045692⟩,⟨false,1998694144007⟩⟩, [
        ⟨⟨false,1989375074243⟩,⟨false,1990034798376⟩⟩,
        ⟨⟨true,182593153021⟩,⟨true,182416165862⟩⟩,
        ⟨⟨false,17256634308⟩,⟨false,17288288851⟩⟩, ⟨⟨true,1682085351⟩,⟨true,1677215715⟩⟩,
        ⟨⟨false,166786852⟩,⟨false,167482237⟩⟩, ⟨⟨true,17000626⟩,⟨true,16905366⟩⟩,
        ⟨⟨false,1740781⟩,⟨false,1753532⟩⟩, ⟨⟨true,183296⟩,⟨true,181596⟩⟩,
        ⟨⟨false,19134⟩,⟨false,19386⟩⟩, ⟨⟨true,2087⟩,⟨true,2020⟩⟩,
        ⟨⟨false,195⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1998030045692⟩,⟨false,1998694144007⟩⟩,
        ⟨⟨true,183435747917⟩,⟨true,183257467110⟩⟩,
        ⟨⟨false,17340305414⟩,⟨false,17372189839⟩⟩, ⟨⟨true,1690602241⟩,⟨true,1685697519⟩⟩,
        ⟨⟨false,167660345⟩,⟨false,168360724⟩⟩, ⟨⟨true,17092446⟩,⟨true,16996507⟩⟩,
        ⟨⟨false,1750396⟩,⟨false,1763231⟩⟩, ⟨⟨true,184332⟩,⟨true,182616⟩⟩,
        ⟨⟨false,19246⟩,⟨false,19498⟩⟩, ⟨⟨true,2098⟩,⟨true,2032⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2886846930801⟩,⟨false,2887761796889⟩⟩, [
        ⟨⟨false,2877550536259⟩,⟨false,2878459891135⟩⟩,
        ⟨⟨true,213041028083⟩,⟨true,212798958920⟩⟩,
        ⟨⟨false,18536728159⟩,⟨false,18574720628⟩⟩, ⟨⟨true,1741603932⟩,⟨true,1736245282⟩⟩,
        ⟨⟨false,169649867⟩,⟨false,170381021⟩⟩, ⟨⟨true,17146618⟩,⟨true,17048790⟩⟩,
        ⟨⟨false,1748115⟩,⟨false,1761079⟩⟩, ⟨⟨true,183714⟩,⟨true,181961⟩⟩,
        ⟨⟨false,19135⟩,⟨false,19435⟩⟩, ⟨⟨true,2119⟩,⟨true,2004⟩⟩,
        ⟨⟨false,179⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2886846930801⟩,⟨false,2887761796889⟩⟩,
        ⟨⟨true,213913350394⟩,⟨true,213669842992⟩⟩,
        ⟨⟨false,18621834392⟩,⟨false,18660069245⟩⟩, ⟨⟨true,1750193706⟩,⟨true,1744799006⟩⟩,
        ⟨⟨false,170527046⟩,⟨false,171263264⟩⟩, ⟨⟨true,17238635⟩,⟨true,17140123⟩⟩,
        ⟨⟨false,1757739⟩,⟨false,1770789⟩⟩, ⟨⟨true,184751⟩,⟨true,182981⟩⟩,
        ⟨⟨false,19247⟩,⟨false,19547⟩⟩, ⟨⟨true,2130⟩,⟨true,2016⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3238062424196⟩,⟨false,3239096424624⟩⟩, [
        ⟨⟨false,3228616145392⟩,⟨false,3229644803325⟩⟩,
        ⟨⟨true,204620492408⟩,⟨true,204356015306⟩⟩,
        ⟨⟨false,18835687170⟩,⟨false,18874681713⟩⟩, ⟨⟨true,1729225065⟩,⟨true,1723800677⟩⟩,
        ⟨⟨false,170206401⟩,⟨false,170942379⟩⟩, ⟨⟨true,17120308⟩,⟨true,17022101⟩⟩,
        ⟨⟨false,1749385⟩,⟨false,1762414⟩⟩, ⟨⟨true,183668⟩,⟨true,181867⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19468⟩⟩, ⟨⟨true,2135⟩,⟨true,1972⟩⟩,
        ⟨⟨false,163⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3238062424196⟩,⟨false,3239096424624⟩⟩,
        ⟨⟨true,205486595177⟩,⟨true,205220700563⟩⟩,
        ⟨⟨false,18921073383⟩,⟨false,18960309618⟩⟩, ⟨⟨true,1737801626⟩,⟨true,1732341100⟩⟩,
        ⟨⟨false,171084227⟩,⟨false,171825275⟩⟩, ⟨⟨true,17212294⟩,⟨true,17113402⟩⟩,
        ⟨⟨false,1759011⟩,⟨false,1772125⟩⟩, ⟨⟨true,184705⟩,⟨true,182887⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19580⟩⟩, ⟨⟨true,2146⟩,⟨true,1984⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3361336735379⟩,⟨false,3362437466624⟩⟩, [
        ⟨⟨false,3351449012475⟩,⟨false,3352544788649⟩⟩,
        ⟨⟨true,194426774982⟩,⟨true,194154899080⟩⟩,
        ⟨⟨false,19715789258⟩,⟨false,19755904524⟩⟩, ⟨⟨true,1650275401⟩,⟨true,1644726061⟩⟩,
        ⟨⟨false,177540687⟩,⟨false,178291925⟩⟩, ⟨⟨true,16417626⟩,⟨true,16317251⟩⟩,
        ⟨⟨false,1818514⟩,⟨false,1831870⟩⟩, ⟨⟨true,176727⟩,⟨true,174852⟩⟩,
        ⟨⟨false,19810⟩,⟨false,20210⟩⟩, ⟨⟨true,2083⟩,⟨true,1872⟩⟩,
        ⟨⟨false,150⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3361336735379⟩,⟨false,3362437466624⟩⟩,
        ⟨⟨true,195253280415⟩,⟨true,194979993311⟩⟩,
        ⟨⟨false,19804855353⟩,⟨false,19845211815⟩⟩, ⟨⟨true,1658499188⟩,⟨true,1652913743⟩⟩,
        ⟨⟨false,178453229⟩,⟨false,179209574⟩⟩, ⟨⟨true,16506121⟩,⟨true,16405049⟩⟩,
        ⟨⟨false,1828497⟩,⟨false,1841940⟩⟩, ⟨⟨true,177728⟩,⟨true,175833⟩⟩,
        ⟨⟨false,19926⟩,⟨false,20326⟩⟩, ⟨⟨true,2094⟩,⟨true,1884⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,781684047872⟩,⟨false,790273982464⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,781684047872⟩,⟨false,790273982464⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z72B1
