import Discharge.CalEarly.P2Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z66B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z66D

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

private def midA : Iv := ⟨⟨false,14811401303365⟩,⟨false,14813480042006⟩⟩
private def halfA : Iv := ⟨⟨false,3799438816809⟩,⟨false,3799486658713⟩⟩
private def midB : Iv := ⟨⟨false,22624046101446⟩,⟨false,22626240723983⟩⟩
private def halfB : Iv := ⟨⟨false,4013205981267⟩,⟨false,4013274023270⟩⟩
private def midDiff : Iv := ⟨⟨true,7812760681979⟩,⟨true,7812644798078⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3891239815396⟩,⟨true,3891178246299⟩⟩,
    ⟨⟨false,129429164561⟩,⟨false,129429592155⟩⟩, ⟨⟨false,824346632⟩,⟨false,824444642⟩⟩,
    ⟨⟨true,15658148⟩,⟨true,15657124⟩⟩, ⟨⟨true,777253⟩,⟨true,777185⟩⟩,
    ⟨⟨false,14890⟩,⟨false,14896⟩⟩, ⟨⟨false,819⟩,⟨false,822⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3891179057393⟩,⟨false,3891239036763⟩⟩,
    ⟨⟨false,132020378155⟩,⟨false,132021371647⟩⟩, ⟨⟨false,1177035683⟩,⟨false,1177133491⟩⟩,
    ⟨⟨true,13616594⟩,⟨true,13616460⟩⟩, ⟨⟨true,1045233⟩,⟨true,1045135⟩⟩,
    ⟨⟨false,10916⟩,⟨false,10920⟩⟩, ⟨⟨false,1356⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1172458067235⟩,⟨false,1172791734334⟩⟩, [
        ⟨⟨false,1166161970643⟩,⟨false,1166499548644⟩⟩,
        ⟨⟨true,120673634511⟩,⟨true,120564871803⟩⟩,
        ⟨⟨false,12543818230⟩,⟨false,12563376227⟩⟩, ⟨⟨true,1316094333⟩,⟨true,1313125823⟩⟩,
        ⟨⟨false,138278646⟩,⟨false,138694422⟩⟩, ⟨⟨true,14699897⟩,⟨true,14644257⟩⟩,
        ⟨⟨false,1559272⟩,⟨false,1566526⟩⟩, ⟨⟨true,167818⟩,⟨true,166863⟩⟩,
        ⟨⟨false,17931⟩,⟨false,18079⟩⟩, ⟨⟨true,1975⟩,⟨true,1916⟩⟩,
        ⟨⟨false,185⟩,⟨false,235⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩], [
        ⟨⟨false,1172458067235⟩,⟨false,1172791734334⟩⟩,
        ⟨⟨true,121332804751⟩,⟨true,121223986067⟩⟩,
        ⟨⟨false,12613228271⟩,⟨false,12632844093⟩⟩, ⟨⟨true,1323457293⟩,⟨true,1320476845⟩⟩,
        ⟨⟨false,139061387⟩,⟨false,139479089⟩⟩, ⟨⟨true,14783953⟩,⟨true,14728033⟩⟩,
        ⟨⟨false,1568278⟩,⟨false,1575578⟩⟩, ⟨⟨true,168795⟩,⟨true,167837⟩⟩,
        ⟨⟨false,18035⟩,⟨false,18185⟩⟩, ⟨⟨true,1989⟩,⟨true,1928⟩⟩,
        ⟨⟨false,187⟩,⟨false,237⟩⟩, ⟨⟨true,49⟩,⟨false,1⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1978265538677⟩,⟨false,1978777248637⟩⟩, [
        ⟨⟨false,1969698480963⟩,⟨false,1970216332333⟩⟩,
        ⟨⟨true,180691678269⟩,⟨true,180518163344⟩⟩,
        ⟨⟨false,17072242086⟩,⟨false,17100928922⟩⟩, ⟨⟨true,1663190291⟩,⟨true,1659173027⟩⟩,
        ⟨⟨false,165012278⟩,⟨false,165538328⟩⟩, ⟨⟨true,16797212⟩,⟨true,16730488⟩⟩,
        ⟨⟨false,1723579⟩,⟨false,1731941⟩⟩, ⟨⟨true,180989⟩,⟨true,179899⟩⟩,
        ⟨⟨false,18954⟩,⟨false,19155⟩⟩, ⟨⟨true,2084⟩,⟨true,1976⟩⟩,
        ⟨⟨false,171⟩,⟨false,269⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩], [
        ⟨⟨false,1978265538677⟩,⟨false,1978777248637⟩⟩,
        ⟨⟨true,181524400159⟩,⟨true,181350820790⟩⟩,
        ⟨⟨false,17155059407⟩,⟨false,17183819504⟩⟩, ⟨⟨true,1671601995⟩,⟨true,1667570358⟩⟩,
        ⟨⟨false,165877432⟩,⟨false,166405704⟩⟩, ⟨⟨true,16887846⟩,⟨true,16820810⟩⟩,
        ⟨⟨false,1733109⟩,⟨false,1741519⟩⟩, ⟨⟨true,182007⟩,⟨true,180915⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19266⟩⟩, ⟨⟨true,2098⟩,⟨true,1988⟩⟩,
        ⟨⟨false,173⟩,⟨false,271⟩⟩, ⟨⟨true,81⟩,⟨false,17⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2515831904975⟩,⟨false,2516428497106⟩⟩, [
        ⟨⟨false,2506685193624⟩,⟨false,2507288880866⟩⟩,
        ⟨⟨true,205237490069⟩,⟨true,205025457322⟩⟩,
        ⟨⟨false,18228068274⟩,⟨false,18260408543⟩⟩, ⟨⟨true,1719578562⟩,⟨true,1715285466⟩⟩,
        ⟨⟨false,167804819⟩,⟨false,168349989⟩⟩, ⟨⟨true,16940403⟩,⟨true,16872383⟩⟩,
        ⟨⟨false,1730900⟩,⟨false,1739380⟩⟩, ⟨⟨true,181403⟩,⟨true,180261⟩⟩,
        ⟨⟨false,18954⟩,⟨false,19203⟩⟩, ⟨⟨true,2116⟩,⟨true,1960⟩⟩,
        ⟨⟨false,155⟩,⟨false,301⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩], [
        ⟨⟨false,2515831904975⟩,⟨false,2516428497106⟩⟩,
        ⟨⟨true,206098357590⟩,⟨true,205886255058⟩⟩,
        ⟨⟨false,18312286054⟩,⟨false,18344702601⟩⟩, ⟨⟨true,1728061737⟩,⟨true,1723753969⟩⟩,
        ⟨⟨false,168673654⟩,⟨false,169221072⟩⟩, ⟨⟨true,17031232⟩,⟨true,16962898⟩⟩,
        ⟨⟨false,1740441⟩,⟨false,1748967⟩⟩, ⟨⟨true,182421⟩,⟨true,181278⟩⟩,
        ⟨⟨false,19061⟩,⟨false,19314⟩⟩, ⟨⟨true,2130⟩,⟨true,1972⟩⟩,
        ⟨⟨false,157⟩,⟨false,303⟩⟩, ⟨⟨true,113⟩,⟨false,33⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2863928421189⟩,⟨false,2864558236071⟩⟩, [
        ⟨⟨false,2854721917778⟩,⟨false,2855359003581⟩⟩,
        ⟨⟨true,210993032219⟩,⟨true,210757823198⟩⟩,
        ⟨⟨false,18346979348⟩,⟨false,18380280632⟩⟩, ⟨⟨true,1722345053⟩,⟨true,1718017792⟩⟩,
        ⟨⟨false,167871235⟩,⟨false,168417615⟩⟩, ⟨⟨true,16942137⟩,⟨true,16874040⟩⟩,
        ⟨⟨false,1730923⟩,⟨false,1739451⟩⟩, ⟨⟨true,181435⟩,⟨true,180245⟩⟩,
        ⟨⟨false,18938⟩,⟨false,19235⟩⟩, ⟨⟨true,2148⟩,⟨true,1944⟩⟩,
        ⟨⟨false,139⟩,⟨false,333⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩], [
        ⟨⟨false,2863928421189⟩,⟨false,2864558236071⟩⟩,
        ⟨⟨true,211855276089⟩,⟨true,211619994396⟩⟩,
        ⟨⟨false,18431230522⟩,⟨false,18464608330⟩⟩, ⟨⟨true,1730829081⟩,⟨true,1726487138⟩⟩,
        ⟨⟨false,168740093⟩,⟨false,169288721⟩⟩, ⟨⟨true,17032966⟩,⟨true,16964555⟩⟩,
        ⟨⟨false,1740464⟩,⟨false,1749038⟩⟩, ⟨⟨true,182453⟩,⟨true,181262⟩⟩,
        ⟨⟨false,19045⟩,⟨false,19346⟩⟩, ⟨⟨true,2162⟩,⟨true,1956⟩⟩,
        ⟨⟨false,141⟩,⟨false,335⟩⟩, ⟨⟨true,145⟩,⟨false,49⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3082714533100⟩,⟨false,3083366063993⟩⟩, [
        ⟨⟨false,3073482071385⟩,⟨false,3074140995718⟩⟩,
        ⟨⟨true,208187960041⟩,⟨true,207938469960⟩⟩,
        ⟨⟨false,18398566724⟩,⟨false,18432269162⟩⟩, ⟨⟨true,1721261340⟩,⟨true,1716921217⟩⟩,
        ⟨⟨false,167895686⟩,⟨false,168442517⟩⟩, ⟨⟨true,16941577⟩,⟨true,16873425⟩⟩,
        ⟨⟨false,1730918⟩,⟨false,1739494⟩⟩, ⟨⟨true,181451⟩,⟨true,180213⟩⟩,
        ⟨⟨false,18922⟩,⟨false,19267⟩⟩, ⟨⟨true,2164⟩,⟨true,1912⟩⟩,
        ⟨⟨false,123⟩,⟨false,365⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩], [
        ⟨⟨false,3082714533100⟩,⟨false,3083366063993⟩⟩,
        ⟨⟨true,209049657117⟩,⟨true,208800097672⟩⟩,
        ⟨⟨false,18482830208⟩,⟨false,18516609229⟩⟩, ⟨⟨true,1729745077⟩,⟨true,1725390270⟩⟩,
        ⟨⟨false,168764553⟩,⟨false,169313629⟩⟩, ⟨⟨true,17032406⟩,⟨true,16963940⟩⟩,
        ⟨⟨false,1740459⟩,⟨false,1749081⟩⟩, ⟨⟨true,182469⟩,⟨true,181230⟩⟩,
        ⟨⟨false,19029⟩,⟨false,19378⟩⟩, ⟨⟨true,2178⟩,⟨true,1924⟩⟩,
        ⟨⟨false,125⟩,⟨false,367⟩⟩, ⟨⟨true,161⟩,⟨false,81⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3216186411772⟩,⟨false,3216862077716⟩⟩, [
        ⟨⟨false,3206829050419⟩,⟨false,3207512424685⟩⟩,
        ⟨⟨true,202538459083⟩,⟨true,202279920112⟩⟩,
        ⟨⟨false,18647571643⟩,⟨false,18681963709⟩⟩, ⟨⟨true,1709881624⟩,⟨true,1705493927⟩⟩,
        ⟨⟨false,168432676⟩,⟨false,168982709⟩⟩, ⟨⟨true,16915544⟩,⟨true,16847154⟩⟩,
        ⟨⟨false,1732190⟩,⟨false,1740822⟩⟩, ⟨⟨true,181409⟩,⟨true,180123⟩⟩,
        ⟨⟨false,18906⟩,⟨false,19299⟩⟩, ⟨⟨true,2180⟩,⟨true,1880⟩⟩,
        ⟨⟨false,107⟩,⟨false,397⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩], [
        ⟨⟨false,3216186411772⟩,⟨false,3216862077716⟩⟩,
        ⟨⟨true,203394447013⟩,⟨true,203135846945⟩⟩,
        ⟨⟨false,18732104659⟩,⟨false,18766573160⟩⟩, ⟨⟨true,1718352298⟩,⟨true,1713949878⟩⟩,
        ⟨⟨false,169302188⟩,⟨false,169854470⟩⟩, ⟨⟨true,17006340⟩,⟨true,16937637⟩⟩,
        ⟨⟨false,1741734⟩,⟨false,1750412⟩⟩, ⟨⟨true,182427⟩,⟨true,181140⟩⟩,
        ⟨⟨false,19013⟩,⟨false,19410⟩⟩, ⟨⟨true,2194⟩,⟨true,1892⟩⟩,
        ⟨⟨false,109⟩,⟨false,399⟩⟩, ⟨⟨true,177⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3295222654583⟩,⟨false,3295919166715⟩⟩, [
        ⟨⟨false,3285656953232⟩,⟨false,3286361477020⟩⟩,
        ⟨⟨true,196855692896⟩,⟨true,196591303131⟩⟩,
        ⟨⟨false,19062988198⟩,⟨false,19098141601⟩⟩, ⟨⟨true,1679094622⟩,⟨true,1674628856⟩⟩,
        ⟨⟨false,170744433⟩,⟨false,171302387⟩⟩, ⟨⟨true,16739792⟩,⟨true,16670589⟩⟩,
        ⟨⟨false,1745693⟩,⟨false,1754436⟩⟩, ⟨⟨true,180380⟩,⟨true,179041⟩⟩,
        ⟨⟨false,18965⟩,⟨false,19406⟩⟩, ⟨⟨true,2195⟩,⟨true,1847⟩⟩, ⟨⟨false,91⟩,⟨false,429⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩], [
        ⟨⟨false,3295222654583⟩,⟨false,3295919166715⟩⟩,
        ⟨⟨true,197696241330⟩,⟨true,197431799362⟩⟩,
        ⟨⟨false,19148680772⟩,⟨false,19183910607⟩⟩, ⟨⟨true,1687477118⟩,⟨true,1682996562⟩⟩,
        ⟨⟨false,171620727⟩,⟨false,172180946⟩⟩, ⟨⟨true,16830061⟩,⟨true,16760542⟩⟩,
        ⟨⟨false,1755279⟩,⟨false,1764067⟩⟩, ⟨⟨true,181396⟩,⟨true,180055⟩⟩,
        ⟨⟨false,19072⟩,⟨false,19518⟩⟩, ⟨⟨true,2209⟩,⟨true,1859⟩⟩, ⟨⟨false,93⟩,⟨false,431⟩⟩,
        ⟨⟨true,193⟩,⟨false,145⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3340651242835⟩,⟨false,3341363566313⟩⟩, [
        ⟨⟨false,3330847947096⟩,⟨false,3331568498826⟩⟩,
        ⟨⟨true,192246758638⟩,⟨true,191978545856⟩⟩,
        ⟨⟨false,19536342323⟩,⟨false,19572174441⟩⟩, ⟨⟨true,1630135229⟩,⟨true,1625572431⟩⟩,
        ⟨⟨false,175843684⟩,⟨false,176414369⟩⟩, ⟨⟨true,16205115⟩,⟨true,16134211⟩⟩,
        ⟨⟨false,1802115⟩,⟨false,1811103⟩⟩, ⟨⟨true,174407⟩,⟨true,172997⟩⟩,
        ⟨⟨false,19582⟩,⟨false,20072⟩⟩, ⟨⟨true,2148⟩,⟨true,1752⟩⟩, ⟨⟨false,76⟩,⟨false,462⟩⟩,
        ⟨⟨true,209⟩,⟨false,177⟩⟩], [
        ⟨⟨false,3340651242835⟩,⟨false,3341363566313⟩⟩,
        ⟨⟨true,193062732828⟩,⟨true,192794474311⟩⟩,
        ⟨⟨false,19624594466⟩,⟨false,19660503655⟩⟩, ⟨⟨true,1638249303⟩,⟨true,1633671532⟩⟩,
        ⟨⟨false,176748312⟩,⟨false,177321301⟩⟩, ⟨⟨true,16292374⟩,⟨true,16221147⟩⟩,
        ⟨⟨false,1812022⟩,⟨false,1821056⟩⟩, ⟨⟨true,175389⟩,⟨true,173976⟩⟩,
        ⟨⟨false,19690⟩,⟨false,20189⟩⟩, ⟨⟨true,2162⟩,⟨true,1764⟩⟩, ⟨⟨false,78⟩,⟨false,464⟩⟩,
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
    ⟨true, ⟨⟨false,3153121364148⟩,⟨false,3154467640612⟩⟩, [
        ⟨⟨false,3135334264602⟩,⟨false,3136686724140⟩⟩,
        ⟨⟨true,332659854858⟩,⟨true,332303739607⟩⟩,
        ⟨⟨false,35434052904⟩,⟨false,35496286408⟩⟩, ⟨⟨true,3810005613⟩,⟨true,3800559285⟩⟩,
        ⟨⟨false,409929696⟩,⟨false,411265872⟩⟩, ⟨⟨true,44633276⟩,⟨true,44451942⟩⟩,
        ⟨⟨false,4844716⟩,⟨false,4868699⟩⟩, ⟨⟨true,533664⟩,⟨true,530527⟩⟩,
        ⟨⟨false,58340⟩,⟨false,58776⟩⟩, ⟨⟨true,6516⟩,⟨true,6426⟩⟩,
        ⟨⟨false,690⟩,⟨false,746⟩⟩, ⟨⟨true,105⟩,⟨true,54⟩⟩], [
        ⟨⟨false,3153121364148⟩,⟨false,3154467640612⟩⟩,
        ⟨⟨true,334568438118⟩,⟨true,334211595012⟩⟩,
        ⟨⟨false,35639841326⟩,⟨false,35702312102⟩⟩, ⟨⟨true,3832365493⟩,⟨true,3822875266⟩⟩,
        ⟨⟨false,412361947⟩,⟨false,413704992⟩⟩, ⟨⟨true,44900630⟩,⟨true,44718304⟩⟩,
        ⟨⟨false,4874014⟩,⟨false,4898138⟩⟩, ⟨⟨true,536921⟩,⟨true,533760⟩⟩,
        ⟨⟨false,58702⟩,⟨false,59138⟩⟩, ⟨⟨true,6554⟩,⟨true,6469⟩⟩,
        ⟨⟨false,694⟩,⟨false,749⟩⟩, ⟨⟨true,105⟩,⟨true,55⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4800281773930⟩,⟨false,4802214403729⟩⟩, [
        ⟨⟨false,4777569778451⟩,⟨false,4779511826488⟩⟩,
        ⟨⟨true,459070226563⟩,⟨true,458556466767⟩⟩,
        ⟨⟨false,45254330038⟩,⟨false,45338345328⟩⟩, ⟨⟨true,4584822215⟩,⟨true,4572853173⟩⟩,
        ⟨⟨false,471289094⟩,⟨false,472894919⟩⟩, ⟨⟨true,49581998⟩,⟨true,49373059⟩⟩,
        ⟨⟨false,5242785⟩,⟨false,5269548⟩⟩, ⟨⟨true,566403⟩,⟨true,562964⟩⟩,
        ⟨⟨false,60986⟩,⟨false,61486⟩⟩, ⟨⟨true,6763⟩,⟨true,6621⟩⟩,
        ⟨⟨false,686⟩,⟨false,791⟩⟩, ⟨⟨true,137⟩,⟨true,38⟩⟩], [
        ⟨⟨false,4800281773930⟩,⟨false,4802214403729⟩⟩,
        ⟨⟨true,461366281793⟩,⟨true,460851640027⟩⟩,
        ⟨⟨false,45490892056⟩,⟨false,45575191549⟩⟩, ⟨⟨true,4609656992⟩,⟨true,4597637325⟩⟩,
        ⟨⟨false,473921005⟩,⟨false,475534505⟩⟩, ⟨⟨true,49865716⟩,⟨true,49655701⟩⟩,
        ⟨⟨false,5273420⟩,⟨false,5300333⟩⟩, ⟨⟨true,569773⟩,⟨true,566309⟩⟩,
        ⟨⟨false,61358⟩,⟨false,61859⟩⟩, ⟨⟨true,6803⟩,⟨true,6665⟩⟩,
        ⟨⟨false,690⟩,⟨false,794⟩⟩, ⟨⟨true,137⟩,⟨true,39⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5632630140006⟩,⟨false,5634800596252⟩⟩, [
        ⟨⟨false,5608948281036⟩,⟨false,5611129316872⟩⟩,
        ⟨⟨true,498624270138⟩,⟨true,498041783559⟩⟩,
        ⟨⟨false,47188380725⟩,⟨false,47278911732⟩⟩, ⟨⟨true,4682636963⟩,⟨true,4670165368⟩⟩,
        ⟨⟨false,476298522⟩,⟨false,477940087⟩⟩, ⟨⟨true,49847306⟩,⟨true,49635902⟩⟩,
        ⟨⟨false,5256781⟩,⟨false,5283739⟩⟩, ⟨⟨true,567193⟩,⟨true,563700⟩⟩,
        ⟨⟨false,61006⟩,⟨false,61554⟩⟩, ⟨⟨true,6795⟩,⟨true,6605⟩⟩,
        ⟨⟨false,670⟩,⟨false,823⟩⟩, ⟨⟨true,169⟩,⟨true,22⟩⟩], [
        ⟨⟨false,5632630140006⟩,⟨false,5634800596252⟩⟩,
        ⟨⟨true,500969155845⟩,⟨true,500385755728⟩⟩,
        ⟨⟨false,47427454848⟩,⟨false,47518276657⟩⟩, ⟨⟨true,4707604186⟩,⟨true,4695081338⟩⟩,
        ⟨⟨false,478937463⟩,⟨false,480586750⟩⟩, ⟨⟨true,50131405⟩,⟨true,49918922⟩⟩,
        ⟨⟨false,5287437⟩,⟨false,5314545⟩⟩, ⟨⟨true,570564⟩,⟨true,567047⟩⟩,
        ⟨⟨false,61378⟩,⟨false,61927⟩⟩, ⟨⟨true,6835⟩,⟨true,6649⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,169⟩,⟨true,23⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,6039493243454⟩,⟨false,6041751671371⟩⟩, [
        ⟨⟨false,6015731660139⟩,⟨false,6018000839755⟩⟩,
        ⟨⟨true,505909355168⟩,⟨true,505296973828⟩⟩,
        ⟨⟨false,47346983525⟩,⟨false,47438813654⟩⟩, ⟨⟨true,4686491148⟩,⟨true,4673971218⟩⟩,
        ⟨⟨false,476394724⟩,⟨false,478038054⟩⟩, ⟨⟨true,49849903⟩,⟨true,49638400⟩⟩,
        ⟨⟨false,5256828⟩,⟨false,5283834⟩⟩, ⟨⟨true,567225⟩,⟨true,563684⟩⟩,
        ⟨⟨false,60990⟩,⟨false,61586⟩⟩, ⟨⟨true,6827⟩,⟨true,6589⟩⟩,
        ⟨⟨false,654⟩,⟨false,855⟩⟩, ⟨⟨true,201⟩,⟨true,6⟩⟩], [
        ⟨⟨false,6039493243454⟩,⟨false,6041751671371⟩⟩,
        ⟨⟨true,508256158852⟩,⟨true,507642858646⟩⟩,
        ⟨⟨false,47586106004⟩,⟨false,47678227328⟩⟩, ⟨⟨true,4711459648⟩,⟨true,4698888453⟩⟩,
        ⟨⟨false,479033698⟩,⟨false,480684752⟩⟩, ⟨⟨true,50134002⟩,⟨true,49921422⟩⟩,
        ⟨⟨false,5287484⟩,⟨false,5314640⟩⟩, ⟨⟨true,570596⟩,⟨true,567031⟩⟩,
        ⟨⟨false,61362⟩,⟨false,61959⟩⟩, ⟨⟨true,6867⟩,⟨true,6633⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,201⟩,⟨true,7⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6231868422115⟩,⟨false,6234169653257⟩⟩, [
        ⟨⟨false,6208085757229⟩,⟨false,6210397846046⟩⟩,
        ⟨⟨true,503596440109⟩,⟨true,502970829261⟩⟩,
        ⟨⟨false,47388873682⟩,⟨false,47481027950⟩⟩, ⟨⟨true,4685617016⟩,⟨true,4673086973⟩⟩,
        ⟨⟨false,476414417⟩,⟨false,478058104⟩⟩, ⟨⟨true,49849457⟩,⟨true,49637901⟩⟩,
        ⟨⟨false,5256820⟩,⟨false,5283874⟩⟩, ⟨⟨true,567242⟩,⟨true,563653⟩⟩,
        ⟨⟨false,60974⟩,⟨false,61618⟩⟩, ⟨⟨true,6844⟩,⟨true,6558⟩⟩,
        ⟨⟨false,638⟩,⟨false,887⟩⟩, ⟨⟨true,218⟩,⟨false,25⟩⟩], [
        ⟨⟨false,6231868422115⟩,⟨false,6234169653257⟩⟩,
        ⟨⟨true,505942802877⟩,⟨true,505316275696⟩⟩,
        ⟨⟨false,47628006094⟩,⟨false,47720451561⟩⟩, ⟨⟨true,4710585278⟩,⟨true,4698003969⟩⟩,
        ⟨⟨false,479053396⟩,⟨false,480704806⟩⟩, ⟨⟨true,50133556⟩,⟨true,49920923⟩⟩,
        ⟨⟨false,5287476⟩,⟨false,5314680⟩⟩, ⟨⟨true,570613⟩,⟨true,567000⟩⟩,
        ⟨⟨false,61346⟩,⟨false,61991⟩⟩, ⟨⟨true,6884⟩,⟨true,6602⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,218⟩,⟨false,24⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6319852170017⟩,⟨false,6322182128718⟩⟩, [
        ⟨⟨false,6295987619974⟩,⟨false,6298328649483⟩⟩,
        ⟨⟨true,499884994810⟩,⟨true,499253342257⟩⟩,
        ⟨⟨false,47552106362⟩,⟨false,47644732749⟩⟩, ⟨⟨true,4678157608⟩,⟨true,4665597584⟩⟩,
        ⟨⟨false,476767119⟩,⟨false,478412816⟩⟩, ⟨⟨true,49832290⟩,⟨true,49620574⟩⟩,
        ⟨⟨false,5257654⟩,⟨false,5284763⟩⟩, ⟨⟨true,567222⟩,⟨true,563585⟩⟩,
        ⟨⟨false,60958⟩,⟨false,61650⟩⟩, ⟨⟨true,6860⟩,⟨true,6526⟩⟩,
        ⟨⟨false,622⟩,⟨false,919⟩⟩, ⟨⟨true,234⟩,⟨false,57⟩⟩], [
        ⟨⟨false,6319852170017⟩,⟨false,6322182128718⟩⟩,
        ⟨⟨true,502227615971⟩,⟨true,501595051601⟩⟩,
        ⟨⟨false,47791415778⟩,⟨false,47884333276⟩⟩, ⟨⟨true,4703117248⟩,⟨true,4690505943⟩⟩,
        ⟨⟨false,479406528⟩,⟨false,481059950⟩⟩, ⟨⟨true,50116369⟩,⟨true,49903575⟩⟩,
        ⟨⟨false,5288311⟩,⟨false,5315571⟩⟩, ⟨⟨true,570593⟩,⟨true,566931⟩⟩,
        ⟨⟨false,61330⟩,⟨false,62023⟩⟩, ⟨⟨true,6900⟩,⟨true,6570⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,234⟩,⟨false,56⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6358777228946⟩,⟨false,6361124020091⟩⟩, [
        ⟨⟨false,6334808375211⟩,⟨false,6337166384855⟩⟩,
        ⟨⟨true,497063447704⟩,⟨true,496428919039⟩⟩,
        ⟨⟨false,47760076066⟩,⟨false,47853091801⟩⟩, ⟨⟨true,4662610996⟩,⟨true,4650010180⟩⟩,
        ⟨⟨false,477945362⟩,⟨false,479594987⟩⟩, ⟨⟨true,49741835⟩,⟨true,49529703⟩⟩,
        ⟨⟨false,5264666⟩,⟨false,5291856⟩⟩, ⟨⟨true,566691⟩,⟨true,563002⟩⟩,
        ⟨⟨false,60977⟩,⟨false,61717⟩⟩, ⟨⟨true,6876⟩,⟨true,6494⟩⟩,
        ⟨⟨false,606⟩,⟨false,951⟩⟩, ⟨⟨true,250⟩,⟨false,89⟩⟩], [
        ⟨⟨false,6358777228946⟩,⟨false,6361124020091⟩⟩,
        ⟨⟨true,499398271898⟩,⟨true,498762835665⟩⟩,
        ⟨⟨false,47999976410⟩,⟨false,48093283370⟩⟩, ⟨⟨true,4687525255⟩,⟨true,4674873125⟩⟩,
        ⟨⟨false,480588302⟩,⟨false,482245653⟩⟩, ⟨⟨true,50025637⟩,⟨true,49812425⟩⟩,
        ⟨⟨false,5295346⟩,⟨false,5322685⟩⟩, ⟨⟨true,570061⟩,⟨true,566347⟩⟩,
        ⟨⟨false,61349⟩,⟨false,62091⟩⟩, ⟨⟨true,6916⟩,⟨true,6538⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,250⟩,⟨false,88⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6375435479662⟩,⟨false,6377791270755⟩⟩, [
        ⟨⟨false,6351377096681⟩,⟨false,6353744178757⟩⟩,
        ⟨⟨true,495350416241⟩,⟨true,494714303277⟩⟩,
        ⟨⟨false,47938438041⟩,⟨false,48031711050⟩⟩, ⟨⟨true,4643907334⟩,⟨true,4631268427⟩⟩,
        ⟨⟨false,479920740⟩,⟨false,481575483⟩⟩, ⟨⟨true,49531742⟩,⟨true,49318937⟩⟩,
        ⟨⟨false,5287143⟩,⟨false,5314460⟩⟩, ⟨⟨true,564287⟩,⟨true,560542⟩⟩,
        ⟨⟨false,61216⟩,⟨false,62005⟩⟩, ⟨⟨true,6872⟩,⟨true,6442⟩⟩,
        ⟨⟨false,590⟩,⟨false,983⟩⟩, ⟨⟨true,266⟩,⟨false,121⟩⟩], [
        ⟨⟨false,6375435479662⟩,⟨false,6377791270755⟩⟩,
        ⟨⟨true,497675851202⟩,⟨true,497038833729⟩⟩,
        ⟨⟨false,48179329985⟩,⟨false,48272894598⟩⟩, ⟨⟨true,4668716117⟩,⟨true,4656025810⟩⟩,
        ⟨⟨false,482574977⟩,⟨false,484237459⟩⟩, ⟨⟨true,49814328⟩,⟨true,49600438⟩⟩,
        ⟨⟨false,5317956⟩,⟨false,5345424⟩⟩, ⟨⟨true,567646⟩,⟨true,563873⟩⟩,
        ⟨⟨false,61591⟩,⟨false,62384⟩⟩, ⟨⟨true,6912⟩,⟨true,6486⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,266⟩,⟨false,120⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨false,296022361324⟩,⟨false,306594588514⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,296022361324⟩,⟨false,306594588514⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z66B0
