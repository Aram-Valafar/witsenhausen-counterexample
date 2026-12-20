import Discharge.CalEarly.P1Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z66B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z66D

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

private def midA : Iv := ⟨⟨false,7415968191053⟩,⟨false,7417599000435⟩⟩
private def halfA : Iv := ⟨⟨false,3667849254724⟩,⟨false,3667869114347⟩⟩
private def midB : Iv := ⟨⟨false,14884952389667⟩,⟨false,14886642106473⟩⟩
private def halfB : Iv := ⟨⟨false,3801134943885⟩,⟨false,3801173991695⟩⟩
private def midDiff : Iv := ⟨⟨true,7469043106040⟩,⟨true,7468984198611⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710176400807⟩,⟨true,3710143098928⟩⟩,
    ⟨⟨false,128647138537⟩,⟨false,128647184416⟩⟩, ⟨⟨false,445018951⟩,⟨false,445110993⟩⟩,
    ⟨⟨true,20145173⟩,⟨true,20144151⟩⟩, ⟨⟨true,492797⟩,⟨true,492706⟩⟩,
    ⟨⟨false,23602⟩,⟨false,23608⟩⟩, ⟨⟨false,538⟩,⟨false,541⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710143868134⟩,⟨false,3710175645431⟩⟩,
    ⟨⟨false,129444375086⟩,⟨false,129444726551⟩⟩, ⟨⟨false,827806672⟩,⟨false,827886381⟩⟩,
    ⟨⟨true,15622730⟩,⟨true,15621890⟩⟩, ⟨⟨true,779482⟩,⟨true,779425⟩⟩,
    ⟨⟨false,14831⟩,⟨false,14836⟩⟩, ⟨⟨false,822⟩,⟨false,826⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,951436518701⟩,⟨false,951594067819⟩⟩, [
        ⟨⟨false,947541385125⟩,⟨false,947702707449⟩⟩,
        ⟨⟨true,84370167837⟩,⟨true,84318753147⟩⟩, ⟨⟨false,7763401675⟩,⟨false,7773591318⟩⟩,
        ⟨⟨true,738349664⟩,⟨true,736709986⟩⟩, ⟨⟨false,71750655⟩,⟨false,71989931⟩⟩,
        ⟨⟨true,7175877⟩,⟨true,7142731⟩⟩, ⟨⟨false,724117⟩,⟨false,728594⟩⟩,
        ⟨⟨true,75131⟩,⟨true,74511⟩⟩, ⟨⟨false,7749⟩,⟨false,7859⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,951436518701⟩,⟨false,951594067819⟩⟩,
        ⟨⟨true,84739987030⟩,⟨true,84688256607⟩⟩, ⟨⟨false,7799393177⟩,⟨false,7809652006⟩⟩,
        ⟨⟨true,741944353⟩,⟨true,740293339⟩⟩, ⟨⟨false,72113974⟩,⟨false,72354920⟩⟩,
        ⟨⟨true,7213505⟩,⟨true,7180130⟩⟩, ⟨⟨false,728013⟩,⟨false,732522⟩⟩,
        ⟨⟨true,75545⟩,⟨true,74922⟩⟩, ⟨⟨false,7795⟩,⟨false,7905⟩⟩, ⟨⟨true,855⟩,⟨true,802⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1631623338925⟩,⟨false,1631827772268⟩⟩, [
        ⟨⟨false,1627296622156⟩,⟨false,1627504427541⟩⟩,
        ⟨⟨true,105782123888⟩,⟨true,105698160901⟩⟩, ⟨⟨false,8624735075⟩,⟨false,8638474927⟩⟩,
        ⟨⟨true,777154221⟩,⟨true,775240472⟩⟩, ⟨⟨false,73576354⟩,⟨false,73835626⟩⟩,
        ⟨⟨true,7267030⟩,⟨true,7232439⟩⟩, ⟨⟨false,728622⟩,⟨false,733234⟩⟩,
        ⟨⟨true,75394⟩,⟨true,74724⟩⟩, ⟨⟨false,7742⟩,⟨false,7900⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1631623338925⟩,⟨false,1631827772268⟩⟩,
        ⟨⟨true,106171325151⟩,⟨true,106086972407⟩⟩, ⟨⟨false,8661641605⟩,⟨false,8675457424⟩⟩,
        ⟨⟨true,780794419⟩,⟨true,778868803⟩⟩, ⟨⟨false,73941941⟩,⟨false,74202918⟩⟩,
        ⟨⟨true,7304776⟩,⟨true,7269956⟩⟩, ⟨⟨false,732524⟩,⟨false,737169⟩⟩,
        ⟨⟨true,75808⟩,⟨true,75136⟩⟩, ⟨⟨false,7788⟩,⟨false,7946⟩⟩, ⟨⟨true,887⟩,⟨true,786⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2067097290699⟩,⟨false,2067342828347⟩⟩, [
        ⟨⟨false,2062556483289⟩,⟨false,2062805486238⟩⟩,
        ⟨⟨true,94264318169⟩,⟨true,94158407352⟩⟩, ⟨⟨false,9051947713⟩,⟨false,9067022240⟩⟩,
        ⟨⟨true,759016676⟩,⟨true,756999605⟩⟩, ⟨⟨false,74404643⟩,⟨false,74671498⟩⟩,
        ⟨⟨true,7227465⟩,⟨true,7192304⟩⟩, ⟨⟨false,730555⟩,⟨false,735242⟩⟩,
        ⟨⟨true,75316⟩,⟨true,74597⟩⟩, ⟨⟨false,7729⟩,⟨false,7935⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2067097290699⟩,⟨false,2067342828347⟩⟩,
        ⟨⟨true,94644402304⟩,⟨true,94538136829⟩⟩, ⟨⟨false,9089269568⟩,⟨false,9104421985⟩⟩,
        ⟨⟨true,762637017⟩,⟨true,760607922⟩⟩, ⟨⟨false,74771210⟩,⟨false,75039782⟩⟩,
        ⟨⟨true,7265162⟩,⟨true,7229772⟩⟩, ⟨⟨false,734459⟩,⟨false,739179⟩⟩,
        ⟨⟨true,75730⟩,⟨true,75009⟩⟩, ⟨⟨false,7775⟩,⟨false,7981⟩⟩, ⟨⟨true,903⟩,⟨true,754⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2316775470578⟩,⟨false,2317080220584⟩⟩, [
        ⟨⟨false,2311302176966⟩,⟨false,2311611048694⟩⟩,
        ⟨⟨true,73170195867⟩,⟨true,73049181771⟩⟩, ⟨⟨false,10911283318⟩,⟨false,10928285026⟩⟩,
        ⟨⟨true,589141778⟩,⟨true,586881388⟩⟩, ⟨⟨false,90427894⟩,⟨false,90731768⟩⟩,
        ⟨⟨true,5673562⟩,⟨true,5633061⟩⟩, ⟨⟨false,884824⟩,⟨false,890274⟩⟩,
        ⟨⟨true,59709⟩,⟨true,58860⟩⟩, ⟨⟨false,9317⟩,⟨false,9576⟩⟩, ⟨⟨true,754⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2316775470578⟩,⟨false,2317080220584⟩⟩,
        ⟨⟨true,73465070708⟩,⟨true,73343734214⟩⟩, ⟨⟨false,10956647763⟩,⟨false,10973722669⟩⟩,
        ⟨⟨true,591982274⟩,⟨true,589709050⟩⟩, ⟨⟨false,90871879⟩,⟨false,91177690⟩⟩,
        ⟨⟨true,5703418⟩,⟨true,5662656⟩⟩, ⟨⟨false,889535⟩,⟨false,895026⟩⟩,
        ⟨⟨true,60040⟩,⟨true,59187⟩⟩, ⟨⟨false,9372⟩,⟨false,9632⟩⟩, ⟨⟨true,758⟩,⟨true,561⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1993414166980⟩,⟨false,1994075083022⟩⟩, [
        ⟨⟨false,1984775679113⟩,⟨false,1985432234268⟩⟩,
        ⟨⟨true,182208768470⟩,⟨true,182032570234⟩⟩,
        ⟨⟨false,17223780283⟩,⟨false,17255309118⟩⟩, ⟨⟨true,1679200153⟩,⟨true,1674347835⟩⟩,
        ⟨⟨false,166533775⟩,⟨false,167226935⟩⟩, ⟨⟨true,16977969⟩,⟨true,16882987⟩⟩,
        ⟨⟨false,1738818⟩,⟨false,1751536⟩⟩, ⟨⟨true,183123⟩,⟨true,181422⟩⟩,
        ⟨⟨false,19121⟩,⟨false,19371⟩⟩, ⟨⟨true,2086⟩,⟨true,2015⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1993414166980⟩,⟨false,1994075083022⟩⟩,
        ⟨⟨true,183049920290⟩,⟨true,182872432382⟩⟩,
        ⟨⟨false,17307324376⟩,⟨false,17339082442⟩⟩, ⟨⟨true,1687705718⟩,⟨true,1682818395⟩⟩,
        ⟨⟨false,167406285⟩,⟨false,168104423⟩⟩, ⟨⟨true,17069705⟩,⟨true,16974039⟩⟩,
        ⟨⟨false,1748422⟩,⟨false,1761231⟩⟩, ⟨⟨true,184159⟩,⟨true,182446⟩⟩,
        ⟨⟨false,19231⟩,⟨false,19484⟩⟩, ⟨⟨true,2098⟩,⟨true,2029⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2881472053954⟩,⟨false,2882382717268⟩⟩, [
        ⟨⟨false,2872192072011⟩,⟨false,2873097238305⟩⟩,
        ⟨⟨true,212648342517⟩,⟨true,212407250693⟩⟩,
        ⟨⟨false,18504020465⟩,⟨false,18541875314⟩⟩, ⟨⟨true,1738748737⟩,⟨true,1733408012⟩⟩,
        ⟨⟨false,169399475⟩,⟨false,170128381⟩⟩, ⟨⟨true,17124157⟩,⟨true,17026607⟩⟩,
        ⟨⟨false,1746166⟩,⟨false,1759097⟩⟩, ⟨⟨true,183543⟩,⟨true,181787⟩⟩,
        ⟨⟨false,19122⟩,⟨false,19420⟩⟩, ⟨⟨true,2118⟩,⟨true,1999⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2881472053954⟩,⟨false,2882382717268⟩⟩,
        ⟨⟨true,213519236876⟩,⟨true,213276710891⟩⟩,
        ⟨⟨false,18589001028⟩,⟨false,18627097599⟩⟩, ⟨⟨true,1747327286⟩,⟨true,1741950590⟩⟩,
        ⟨⟨false,170275680⟩,⟨false,171009631⟩⟩, ⟨⟨true,17216089⟩,⟨true,17117852⟩⟩,
        ⟨⟨false,1755781⟩,⟨false,1768801⟩⟩, ⟨⟨true,184579⟩,⟨true,182811⟩⟩,
        ⟨⟨false,19232⟩,⟨false,19533⟩⟩, ⟨⟨true,2130⟩,⟨true,2013⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3232910910479⟩,⟨false,3233940427077⟩⟩, [
        ⟨⟨false,3223481131128⟩,⟨false,3224505318117⟩⟩,
        ⟨⟨true,204230119048⟩,⟨true,203966640448⟩⟩,
        ⟨⟨false,18802807794⟩,⟨false,18841663701⟩⟩, ⟨⟨true,1726381946⟩,⟨true,1720975531⟩⟩,
        ⟨⟨false,169955218⟩,⟨false,170688946⟩⟩, ⟨⟨true,17097898⟩,⟨true,16999969⟩⟩,
        ⟨⟨false,1747434⟩,⟨false,1760427⟩⟩, ⟨⟨true,183497⟩,⟨true,181693⟩⟩,
        ⟨⟨false,19107⟩,⟨false,19453⟩⟩, ⟨⟨true,2134⟩,⟨true,1967⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3232910910479⟩,⟨false,3233940427077⟩⟩,
        ⟨⟨true,205094799923⟩,⟨true,204829907889⟩⟩,
        ⟨⟨false,18888067936⟩,⟨false,18927164883⟩⟩, ⟨⟨true,1734947304⟩,⟨true,1729504838⟩⟩,
        ⟨⟨false,170832066⟩,⟨false,171570848⟩⟩, ⟨⟨true,17189798⟩,⟨true,17091182⟩⟩,
        ⟨⟨false,1757050⟩,⟨false,1770134⟩⟩, ⟨⟨true,184533⟩,⟨true,182717⟩⟩,
        ⟨⟨false,19217⟩,⟨false,19566⟩⟩, ⟨⟨true,2146⟩,⟨true,1981⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3356451461635⟩,⟨false,3357547701782⟩⟩, [
        ⟨⟨false,3346579536417⟩,⟨false,3347670834329⟩⟩,
        ⟨⟨true,194017401628⟩,⟨true,193746515501⟩⟩,
        ⟨⟨false,19684311364⟩,⟨false,19724288194⟩⟩, ⟨⟨true,1647326545⟩,⟨true,1641795228⟩⟩,
        ⟨⟨false,177297548⟩,⟨false,178046533⟩⟩, ⟨⟨true,16394615⟩,⟨true,16294517⟩⟩,
        ⟨⟨false,1816606⟩,⟨false,1829926⟩⟩, ⟨⟨true,176553⟩,⟨true,174676⟩⟩,
        ⟨⟨false,19798⟩,⟨false,20194⟩⟩, ⟨⟨true,2082⟩,⟨true,1867⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3356451461635⟩,⟨false,3357547701782⟩⟩,
        ⟨⟨true,194842432398⟩,⟨true,194570138825⟩⟩,
        ⟨⟨false,19773255417⟩,⟨false,19813472784⟩⟩, ⟨⟨true,1655538824⟩,⟨true,1649971494⟩⟩,
        ⟨⟨false,178209137⟩,⟨false,178963211⟩⟩, ⟨⟨true,16483017⟩,⟨true,16382223⟩⟩,
        ⟨⟨false,1826580⟩,⟨false,1839992⟩⟩, ⟨⟨true,177552⟩,⟨true,175662⟩⟩,
        ⟨⟨false,19910⟩,⟨false,20312⟩⟩, ⟨⟨true,2094⟩,⟨true,1881⟩⟩,
        ⟨⟨false,152⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,670014898176⟩,⟨false,678604832768⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,670014898176⟩,⟨false,678604832768⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z66B0
