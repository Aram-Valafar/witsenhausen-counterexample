import Discharge.CalEarly.P1Z53D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z53B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z53D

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

private def midA : Iv := ⟨⟨false,7373570187751⟩,⟨false,7375200772049⟩⟩
private def halfA : Iv := ⟨⟨false,3667334438194⟩,⟨false,3667354184360⟩⟩
private def midB : Iv := ⟨⟨false,14841025765968⟩,⟨false,14842715038680⟩⟩
private def halfB : Iv := ⟨⟨false,3800121140019⟩,⟨false,3800160082275⟩⟩
private def midDiff : Iv := ⟨⟨true,7467514266633⟩,⟨true,7467455578215⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709351154735⟩,⟨true,3709318462605⟩⟩,
    ⟨⟨false,128645959522⟩,⟨false,128646004464⟩⟩, ⟨⟨false,442637591⟩,⟨false,442729554⟩⟩,
    ⟨⟨true,20171554⟩,⟨true,20170535⟩⟩, ⟨⟨true,490596⟩,⟨true,490505⟩⟩,
    ⟨⟨false,23660⟩,⟨false,23667⟩⟩, ⟨⟨false,536⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709318981721⟩,⟨false,3709350649446⟩⟩,
    ⟨⟨false,129435270460⟩,⟨false,129435619502⟩⟩, ⟨⟨false,825740814⟩,⟨false,825820478⟩⟩,
    ⟨⟨true,15643848⟩,⟨true,15643012⟩⟩, ⟨⟨true,778144⟩,⟨true,778087⟩⟩,
    ⟨⟨false,14866⟩,⟨false,14872⟩⟩, ⟨⟨false,820⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947659935289⟩,⟨false,947817151577⟩⟩, [
        ⟨⟨false,943781312978⟩,⟨false,943942269875⟩⟩,
        ⟨⟨true,84023094367⟩,⟨true,83972551317⟩⟩, ⟨⟨false,7730569692⟩,⟨false,7740603151⟩⟩,
        ⟨⟨true,735133314⟩,⟨true,733516175⟩⟩, ⟨⟨false,71433214⟩,⟨false,71669490⟩⟩,
        ⟨⟨true,7143366⟩,⟨true,7110611⟩⟩, ⟨⟨false,720817⟩,⟨false,725246⟩⟩,
        ⟨⟨true,74779⟩,⟨true,74170⟩⟩, ⟨⟨false,7714⟩,⟨false,7821⟩⟩, ⟨⟨true,842⟩,⟨true,792⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,947659935289⟩,⟨false,947817151577⟩⟩,
        ⟨⟨true,84391306739⟩,⟨true,84340448430⟩⟩, ⟨⟨false,7766401533⟩,⟨false,7776503719⟩⟩,
        ⟨⟨true,738711760⟩,⟨true,737083370⟩⟩, ⟨⟨false,71794874⟩,⟨false,72032803⟩⟩,
        ⟨⟨true,7180825⟩,⟨true,7147831⟩⟩, ⟨⟨false,724696⟩,⟨false,729153⟩⟩,
        ⟨⟨true,75194⟩,⟨true,74574⟩⟩, ⟨⟨false,7757⟩,⟨false,7865⟩⟩, ⟨⟨true,850⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1626897092911⟩,⟨false,1627100641624⟩⟩, [
        ⟨⟨false,1622587770055⟩,⟨false,1622794695935⟩⟩,
        ⟨⟨true,105395065418⟩,⟨true,105312480987⟩⟩, ⟨⟨false,8590118560⟩,⟨false,8603667355⟩⟩,
        ⟨⟨true,773850252⟩,⟨true,771961327⟩⟩, ⟨⟨false,73254683⟩,⟨false,73510808⟩⟩,
        ⟨⟨true,7234294⟩,⟨true,7200105⟩⟩, ⟨⟨false,725311⟩,⟨false,729873⟩⟩,
        ⟨⟨true,75041⟩,⟨true,74383⟩⟩, ⟨⟨false,7707⟩,⟨false,7862⟩⟩, ⟨⟨true,874⟩,⟨true,776⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1626897092911⟩,⟨false,1627100641624⟩⟩,
        ⟨⟨true,105782616581⟩,⟨true,105699642892⟩⟩, ⟨⟨false,8626863290⟩,⟨false,8640487566⟩⟩,
        ⟨⟨true,777474093⟩,⟨true,775573396⟩⟩, ⟨⟨false,73618606⟩,⟨false,73876419⟩⟩,
        ⟨⟨true,7271872⟩,⟨true,7237441⟩⟩, ⟨⟨false,729195⟩,⟨false,733787⟩⟩,
        ⟨⟨true,75456⟩,⟨true,74787⟩⟩, ⟨⟨false,7750⟩,⟨false,7906⟩⟩, ⟨⟨true,882⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062899716584⟩,⟨false,2063144039178⟩⟩, [
        ⟨⟨false,2058375877010⟩,⟨false,2058623662896⟩⟩,
        ⟨⟨true,93856925289⟩,⟨true,93752644377⟩⟩, ⟨⟨false,9018194768⟩,⟨false,9033068713⟩⟩,
        ⟨⟨true,755673129⟩,⟨true,753681334⟩⟩, ⟨⟨false,74084875⟩,⟨false,74348556⟩⟩,
        ⟨⟨true,7194635⟩,⟨true,7159879⟩⟩, ⟨⟨false,727247⟩,⟨false,731884⟩⟩,
        ⟨⟨true,74963⟩,⟨true,74256⟩⟩, ⟨⟨false,7694⟩,⟨false,7897⟩⟩, ⟨⟨true,890⟩,⟨true,744⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2062899716584⟩,⟨false,2063144039178⟩⟩,
        ⟨⟨true,94235339642⟩,⟨true,94130704555⟩⟩, ⟨⟨false,9055355765⟩,⟨false,9070307125⟩⟩,
        ⟨⟨true,759277070⟩,⟨true,757273340⟩⟩, ⟨⟨false,74449781⟩,⟨false,74715159⟩⟩,
        ⟨⟨true,7232165⟩,⟨true,7197164⟩⟩, ⟨⟨false,731134⟩,⟨false,735802⟩⟩,
        ⟨⟨true,75377⟩,⟨true,74660⟩⟩, ⟨⟨false,7737⟩,⟨false,7941⟩⟩, ⟨⟨true,898⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313542157501⟩,⟨false,2313845634204⟩⟩, [
        ⟨⟨false,2308081985235⟩,⟨false,2308389571262⟩⟩,
        ⟨⟨true,72678340537⟩,⟨true,72559044354⟩⟩, ⟨⟨false,10885225634⟩,⟨false,10902008044⟩⟩,
        ⟨⟨true,585075043⟩,⟨true,582841934⟩⟩, ⟨⟨false,90177967⟩,⟨false,90478480⟩⟩,
        ⟨⟨true,5633828⟩,⟨true,5593750⟩⟩, ⟨⟨false,882210⟩,⟨false,887611⟩⟩,
        ⟨⟨true,59283⟩,⟨true,58449⟩⟩, ⟨⟨false,9289⟩,⟨false,9546⟩⟩, ⟨⟨true,745⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2313542157501⟩,⟨false,2313845634204⟩⟩,
        ⟨⟨true,72971183753⟩,⟨true,72851565430⟩⟩, ⟨⟨false,10930464204⟩,⟨false,10947319290⟩⟩,
        ⟨⟨true,587895685⟩,⟨true,585649828⟩⟩, ⟨⟨false,90620640⟩,⟨false,90923064⟩⟩,
        ⟨⟨true,5663482⟩,⟨true,5623128⟩⟩, ⟨⟨false,886910⟩,⟨false,892344⟩⟩,
        ⟨⟨true,59614⟩,⟨true,58767⟩⟩, ⟨⟨false,9343⟩,⟨false,9598⟩⟩, ⟨⟨true,752⟩,⟨true,553⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1984221709874⟩,⟨false,1984876308427⟩⟩, [
        ⟨⟨false,1975626553365⟩,⟨false,1976276825326⟩⟩,
        ⟨⟨true,181329724170⟩,⟨true,181155080065⟩⟩,
        ⟨⟨false,17137437160⟩,⟨false,17168705209⟩⟩, ⟨⟨true,1670477985⟩,⟨true,1665664204⟩⟩,
        ⟨⟨false,165644279⟩,⟨false,166332078⟩⟩, ⟨⟨true,16884730⟩,⟨true,16790469⟩⟩,
        ⟨⟨false,1729074⟩,⟨false,1741690⟩⟩, ⟨⟨true,182076⟩,⟨true,180385⟩⟩,
        ⟨⟨false,19011⟩,⟨false,19261⟩⟩, ⟨⟨true,2074⟩,⟨true,2005⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1984221709874⟩,⟨false,1984876308427⟩⟩,
        ⟨⟨true,182166508140⟩,⟨true,181990583895⟩⟩,
        ⟨⟨false,17220534771⟩,⟨false,17252030386⟩⟩, ⟨⟨true,1678936850⟩,⟨true,1674088325⟩⟩,
        ⟨⟨false,166511897⟩,⟨false,167204633⟩⟩, ⟨⟨true,16975939⟩,⟨true,16880999⟩⟩,
        ⟨⟨false,1738625⟩,⟨false,1751331⟩⟩, ⟨⟨true,183100⟩,⟨true,181404⟩⟩,
        ⟨⟨false,19119⟩,⟨false,19370⟩⟩, ⟨⟨true,2086⟩,⟨true,2013⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2870765077629⟩,⟨false,2871667392697⟩⟩, [
        ⟨⟨false,2861530041913⟩,⟨false,2862426897396⟩⟩,
        ⟨⟨true,211701509463⟩,⟨true,211462339068⟩⟩,
        ⟨⟨false,18414461381⟩,⟨false,18452025769⟩⟩, ⟨⟨true,1729863648⟩,⟨true,1724563664⟩⟩,
        ⟨⟨false,168501698⟩,⟨false,169225084⟩⟩, ⟨⟨true,17030471⟩,⟨true,16933653⟩⟩,
        ⟨⟨false,1736399⟩,⟨false,1749227⟩⟩, ⟨⟨true,182494⟩,⟨true,180750⟩⟩,
        ⟨⟨false,19012⟩,⟨false,19310⟩⟩, ⟨⟨true,2106⟩,⟨true,1989⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2870765077629⟩,⟨false,2871667392697⟩⟩,
        ⟨⟨true,212567954743⟩,⟨true,212327360248⟩⟩,
        ⟨⟨false,18498991306⟩,⟨false,18536795701⟩⟩, ⟨⟨true,1738395272⟩,⟨true,1733059584⟩⟩,
        ⟨⟨false,169373001⟩,⟨false,170101388⟩⟩, ⟨⟨true,17121878⟩,⟨true,17024375⟩⟩,
        ⟨⟨false,1745959⟩,⟨false,1758878⟩⟩, ⟨⟨true,183518⟩,⟨true,181769⟩⟩,
        ⟨⟨false,19120⟩,⟨false,19419⟩⟩, ⟨⟨true,2118⟩,⟨true,1997⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3222650953910⟩,⟨false,3223671561057⟩⟩, [
        ⟨⟨false,3213265805351⟩,⟨false,3214281119131⟩⟩,
        ⟨⟨true,203267578829⟩,⟨true,203006059643⟩⟩,
        ⟨⟨false,18713880872⟩,⟨false,18752445481⟩⟩, ⟨⟨true,1717469097⟩,⟨true,1712103358⟩⟩,
        ⟨⟨false,169058727⟩,⟨false,169786939⟩⟩, ⟨⟨true,17004150⟩,⟨true,16906952⟩⟩,
        ⟨⟨false,1737669⟩,⟨false,1750562⟩⟩, ⟨⟨true,182448⟩,⟨true,180656⟩⟩,
        ⟨⟨false,18997⟩,⟨false,19343⟩⟩, ⟨⟨true,2122⟩,⟨true,1957⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3222650953910⟩,⟨false,3223671561057⟩⟩,
        ⟨⟨true,204127796695⟩,⟨true,203864874189⟩⟩,
        ⟨⟨false,18798691026⟩,⟨false,18837494951⟩⟩, ⟨⟨true,1725987503⟩,⟨true,1720585971⟩⟩,
        ⟨⟨false,169930676⟩,⟨false,170663899⟩⟩, ⟨⟨true,17095524⟩,⟨true,16997642⟩⟩,
        ⟨⟨false,1747230⟩,⟨false,1760215⟩⟩, ⟨⟨true,183472⟩,⟨true,181675⟩⟩,
        ⟨⟨false,19105⟩,⟨false,19452⟩⟩, ⟨⟨true,2134⟩,⟨true,1965⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3346725385695⟩,⟨false,3347812701543⟩⟩, [
        ⟨⟨false,3336896091251⟩,⟨false,3337978501448⟩⟩,
        ⟨⟨true,193009672961⟩,⟨true,192740726568⟩⟩,
        ⟨⟨false,19599374622⟩,⟨false,19639061932⟩⟩, ⟨⟨true,1638048716⟩,⟨true,1632557933⟩⟩,
        ⟨⟨false,176435490⟩,⟨false,177178989⟩⟩, ⟨⟨true,16297531⟩,⟨true,16198156⟩⟩,
        ⟨⟨false,1807171⟩,⟨false,1820390⟩⟩, ⟨⟨true,175471⟩,⟨true,173605⟩⟩,
        ⟨⟨false,19690⟩,⟨false,20088⟩⟩, ⟨⟨true,2070⟩,⟨true,1857⟩⟩,
        ⟨⟨false,149⟩,⟨false,345⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3346725385695⟩,⟨false,3347812701543⟩⟩,
        ⟨⟨true,193830058426⟩,⟨true,193559713410⟩⟩,
        ⟨⟨false,19687885961⟩,⟨false,19727812071⟩⟩, ⟨⟨true,1646212371⟩,⟨true,1640685831⟩⟩,
        ⟨⟨false,177342341⟩,⟨false,178090892⟩⟩, ⟨⟨true,16385395⟩,⟨true,16285326⟩⟩,
        ⟨⟨false,1817089⟩,⟨false,1830406⟩⟩, ⟨⟨true,176459⟩,⟨true,174586⟩⟩,
        ⟨⟨false,19805⟩,⟨false,20201⟩⟩, ⟨⟨true,2082⟩,⟨true,1865⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,446676598784⟩,⟨false,455266533376⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,446676598784⟩,⟨false,455266533376⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z53B0
