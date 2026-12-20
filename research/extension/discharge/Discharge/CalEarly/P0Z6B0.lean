import Discharge.CalEarly.P0Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z6B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z6D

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

private def midA : Iv := ⟨⟨true,154618822656⟩,⟨true,148176371712⟩⟩
private def halfA : Iv := ⟨⟨false,3622496251913⟩,⟨false,3622497866190⟩⟩
private def midB : Iv := ⟨⟨false,7132335909361⟩,⟨false,7138859683644⟩⟩
private def halfB : Iv := ⟨⟨false,3664458480104⟩,⟨false,3664538189168⟩⟩
private def midDiff : Iv := ⟨⟨true,7287036055356⟩,⟨true,7286954732017⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609911914483⟩,⟨true,3609869591834⟩⟩,
    ⟨⟨false,128620080807⟩,⟨false,128620082951⟩⟩, ⟨⟨true,9611735⟩,⟨true,9211229⟩⟩,
    ⟨⟨true,22855955⟩,⟨true,22855839⟩⟩, ⟨⟨false,11130⟩,⟨false,11617⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨true,15⟩,⟨true,12⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609866051900⟩,⟨false,3609915531131⟩⟩,
    ⟨⟨false,128639696896⟩,⟨false,128639882646⟩⟩, ⟨⟨false,429042239⟩,⟨false,429410580⟩⟩,
    ⟨⟨true,20320539⟩,⟨true,20316464⟩⟩, ⟨⟨true,478177⟩,⟨true,477826⟩⟩,
    ⟨⟨false,23988⟩,⟨false,24002⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,478269389908⟩,⟨false,478556376869⟩⟩, [
        ⟨⟨false,476399582590⟩,⟨false,476687238185⟩⟩,
        ⟨⟨true,41420639475⟩,⟨true,41373072651⟩⟩, ⟨⟨false,3727625833⟩,⟨false,3733569298⟩⟩,
        ⟨⟨true,348005160⟩,⟨true,347149839⟩⟩, ⟨⟨false,33283798⟩,⟨false,33401433⟩⟩,
        ⟨⟨true,3287088⟩,⟨true,3271366⟩⟩, ⟨⟨false,328283⟩,⟨false,330369⟩⟩,
        ⟨⟨true,33802⟩,⟨true,33507⟩⟩, ⟨⟨false,3453⟩,⟨false,3523⟩⟩, ⟨⟨true,391⟩,⟨true,340⟩⟩,
        ⟨⟨false,17⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,478269389908⟩,⟨false,478556376869⟩⟩,
        ⟨⟨true,41594808269⟩,⟨true,41547302415⟩⟩, ⟨⟨false,3744325175⟩,⟨false,3750295031⟩⟩,
        ⟨⟨true,349651379⟩,⟨true,348791276⟩⟩, ⟨⟨false,33448546⟩,⟨false,33566886⟩⟩,
        ⟨⟨true,3304006⟩,⟨true,3288194⟩⟩, ⟨⟨false,330027⟩,⟨false,332123⟩⟩,
        ⟨⟨true,33987⟩,⟨true,33690⟩⟩, ⟨⟨false,3472⟩,⟨false,3541⟩⟩, ⟨⟨true,393⟩,⟨true,344⟩⟩,
        ⟨⟨false,18⟩,⟨false,67⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1015767727796⟩,⟨false,1016175657208⟩⟩, [
        ⟨⟨false,1013596560363⟩,⟨false,1014006221532⟩⟩,
        ⟨⟨true,56969741184⟩,⟨true,56895366231⟩⟩, ⟨⟨false,4327741581⟩,⟨false,4336156494⟩⟩,
        ⟨⟨true,374339966⟩,⟨true,373302125⟩⟩, ⟨⟨false,34500041⟩,⟨false,34630661⟩⟩,
        ⟨⟨true,3346926⟩,⟨true,3330269⟩⟩, ⟨⟨false,331202⟩,⟨false,333386⟩⟩,
        ⟨⟨true,33981⟩,⟨true,33638⟩⟩, ⟨⟨false,3443⟩,⟨false,3561⟩⟩, ⟨⟨true,423⟩,⟨true,324⟩⟩,
        ⟨⟨false,1⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1015767727796⟩,⟨false,1016175657208⟩⟩,
        ⟨⟨true,57157009347⟩,⟨true,57082754990⟩⟩, ⟨⟨false,4345050846⟩,⟨false,4353495776⟩⟩,
        ⟨⟨true,376016031⟩,⟨true,374973126⟩⟩, ⟨⟨false,34666265⟩,⟨false,34797608⟩⟩,
        ⟨⟨true,3363920⟩,⟨true,3347172⟩⟩, ⟨⟨false,332950⟩,⟨false,335144⟩⟩,
        ⟨⟨true,34166⟩,⟨true,33821⟩⟩, ⟨⟨false,3462⟩,⟨false,3579⟩⟩, ⟨⟨true,425⟩,⟨true,328⟩⟩,
        ⟨⟨false,2⟩,⟨false,99⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1558120560059⟩,⟨false,1558651147875⟩⟩, [
        ⟨⟨false,1555643110027⟩,⟨false,1556176513634⟩⟩,
        ⟨⟨true,41230935120⟩,⟨true,41129830481⟩⟩, ⟨⟨false,4937651608⟩,⟨false,4948585600⟩⟩,
        ⟨⟨true,347714828⟩,⟨true,346490771⟩⟩, ⟨⟨false,35740038⟩,⟨false,35883914⟩⟩,
        ⟨⟨true,3286803⟩,⟨true,3269183⟩⟩, ⟨⟨false,334185⟩,⟨false,336471⟩⟩,
        ⟨⟨true,33849⟩,⟨true,33455⟩⟩, ⟨⟨false,3433⟩,⟨false,3599⟩⟩, ⟨⟨true,439⟩,⟨true,292⟩⟩,
        ⟨⟨true,15⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1558120560059⟩,⟨false,1558651147875⟩⟩,
        ⟨⟨true,41404806314⟩,⟨true,41303882832⟩⟩, ⟨⟨false,4955582700⟩,⟨false,4966550431⟩⟩,
        ⟨⟨true,349360716⟩,⟨true,348131307⟩⟩, ⟨⟨false,35907768⟩,⟨false,36052386⟩⟩,
        ⟨⟨true,3303718⟩,⟨true,3286009⟩⟩, ⟨⟨false,335935⟩,⟨false,338232⟩⟩,
        ⟨⟨true,34033⟩,⟨true,33638⟩⟩, ⟨⟨false,3452⟩,⟨false,3617⟩⟩, ⟨⟨true,441⟩,⟨true,296⟩⟩,
        ⟨⟨true,14⟩,⟨false,131⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049466321441⟩,⟨false,2050292927137⟩⟩, [
        ⟨⟨false,2045062708414⟩,⟨false,2045892838138⟩⟩,
        ⟨⟨false,1333512270⟩,⟨false,1483293030⟩⟩, ⟨⟨false,8777569856⟩,⟨false,8794665495⟩⟩,
        ⟨⟨false,10305930⟩,⟨false,12417392⟩⟩, ⟨⟨false,70100870⟩,⟨false,70366800⟩⟩,
        ⟨⟨false,93396⟩,⟨false,127323⟩⟩, ⟨⟨false,673651⟩,⟨false,678098⟩⟩,
        ⟨⟨false,819⟩,⟨false,1522⟩⟩, ⟨⟨false,7009⟩,⟨false,7247⟩⟩, ⟨⟨true,86⟩,⟨false,113⟩⟩,
        ⟨⟨false,5⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049466321441⟩,⟨false,2050292927137⟩⟩,
        ⟨⟨false,1339330343⟩,⟨false,1488864255⟩⟩, ⟨⟨false,8812739191⟩,⟨false,8829899212⟩⟩,
        ⟨⟨false,10356086⟩,⟨false,12477883⟩⟩, ⟨⟨false,70438966⟩,⟨false,70706361⟩⟩,
        ⟨⟨false,93886⟩,⟨false,128007⟩⟩, ⟨⟨false,677204⟩,⟨false,681674⟩⟩,
        ⟨⟨false,825⟩,⟨false,1529⟩⟩, ⟨⟨false,7049⟩,⟨false,7285⟩⟩, ⟨⟨true,84⟩,⟨false,110⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,926487804443⟩,⟨false,927071953327⟩⟩, [
        ⟨⟨false,922698252073⟩,⟨false,923285407560⟩⟩,
        ⟨⟨true,82156985380⟩,⟨true,82054610785⟩⟩, ⟨⟨false,7550610917⟩,⟨false,7566591179⟩⟩,
        ⟨⟨true,718459837⟩,⟨true,716178101⟩⟩, ⟨⟨false,69725260⟩,⟨false,70035121⟩⟩,
        ⟨⟨true,6980122⟩,⟨true,6939234⟩⟩, ⟨⟨false,703360⟩,⟨false,708684⟩⟩,
        ⟨⟨true,73074⟩,⟨true,72369⟩⟩, ⟨⟨false,7526⟩,⟨false,7647⟩⟩, ⟨⟨true,825⟩,⟨true,773⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,926487804443⟩,⟨false,927071953327⟩⟩,
        ⟨⟨true,82516728698⟩,⟨true,82413928994⟩⟩, ⟨⟨false,7585597143⟩,⟨false,7601661910⟩⟩,
        ⟨⟨true,721955423⟩,⟨true,719660403⟩⟩, ⟨⟨false,70078266⟩,⟨false,70390035⟩⟩,
        ⟨⟨true,7016718⟩,⟨true,6975567⟩⟩, ⟨⟨false,707143⟩,⟨false,712505⟩⟩,
        ⟨⟨true,73480⟩,⟨true,72769⟩⟩, ⟨⟨false,7569⟩,⟨false,7688⟩⟩, ⟨⟨true,829⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1600360391722⟩,⟨false,1601096857902⟩⟩, [
        ⟨⟨false,1596144170703⟩,⟨false,1596883871463⟩⟩,
        ⟨⟨true,103336494419⟩,⟨true,103187936580⟩⟩, ⟨⟨false,8401112286⟩,⟨false,8421402359⟩⟩,
        ⟨⟨true,756801847⟩,⟨true,754203605⟩⟩, ⟨⟨false,71526549⟩,⟨false,71858784⟩⟩,
        ⟨⟨true,7070200⟩,⟨true,7027729⟩⟩, ⟨⟨false,707802⟩,⟨false,713271⟩⟩,
        ⟨⟨true,73335⟩,⟨true,72580⟩⟩, ⟨⟨false,7519⟩,⟨false,7688⟩⟩, ⟨⟨true,857⟩,⟨true,757⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1600360391722⟩,⟨false,1601096857902⟩⟩,
        ⟨⟨true,103715375822⟩,⟨true,103566322739⟩⟩, ⟨⟨false,8437001909⟩,⟨false,8457383298⟩⟩,
        ⟨⟨true,760342377⟩,⟨true,757730310⟩⟩, ⟨⟨false,71881794⟩,⟨false,72215978⟩⟩,
        ⟨⟨true,7106912⟩,⟨true,7064180⟩⟩, ⟨⟨false,711591⟩,⟨false,717098⟩⟩,
        ⟨⟨true,73741⟩,⟨true,72981⟩⟩, ⟨⟨false,7562⟩,⟨false,7729⟩⟩, ⟨⟨true,861⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2039322190963⟩,⟨false,2040159193352⟩⟩, [
        ⟨⟨false,2034889342624⟩,⟨false,2035729793312⟩⟩,
        ⟨⟨true,91703037135⟩,⟨true,91523743483⟩⟩, ⟨⟨false,8833041718⟩,⟨false,8855133797⟩⟩,
        ⟨⟨true,738457782⟩,⟨true,735730709⟩⟩, ⟨⟨false,72364280⟩,⟨false,72705526⟩⟩,
        ⟨⟨true,7030191⟩,⟨true,6987070⟩⟩, ⟨⟨false,709757⟩,⟨false,715304⟩⟩,
        ⟨⟨true,73255⟩,⟨true,72452⟩⟩, ⟨⟨false,7506⟩,⟨false,7723⟩⟩, ⟨⟨true,873⟩,⟨true,725⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039322190963⟩,⟨false,2040159193352⟩⟩,
        ⟨⟨true,92072690876⟩,⟨true,91892938767⟩⟩, ⟨⟨false,8869351667⟩,⟨false,8891537142⟩⟩,
        ⟨⟨true,741978221⟩,⟨true,739237147⟩⟩, ⟨⟨false,72720513⟩,⟨false,73063722⟩⟩,
        ⟨⟨true,7066855⟩,⟨true,7023470⟩⟩, ⟨⟨false,713548⟩,⟨false,719134⟩⟩,
        ⟨⟨true,73661⟩,⟨true,72853⟩⟩, ⟨⟨false,7549⟩,⟨false,7764⟩⟩, ⟨⟨true,877⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2295402840960⟩,⟨false,2296412648583⟩⟩, [
        ⟨⟨false,2290012465967⟩,⟨false,2291026251651⟩⟩,
        ⟨⟨true,70058667109⟩,⟨true,69850080050⟩⟩, ⟨⟨false,10741675996⟩,⟨false,10767291309⟩⟩,
        ⟨⟨true,564019021⟩,⟨true,560868989⟩⟩, ⟨⟨false,88822223⟩,⟨false,89220604⟩⟩,
        ⟨⟨true,5433877⟩,⟨true,5383172⟩⟩, ⟨⟨false,868246⟩,⟨false,874808⟩⟩,
        ⟨⟨true,57220⟩,⟨true,56261⟩⟩, ⟨⟨false,9139⟩,⟨false,9412⟩⟩, ⟨⟨true,726⟩,⟨true,528⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295402840960⟩,⟨false,2296412648583⟩⟩,
        ⟨⟨true,70340792822⟩,⟨true,70131752519⟩⟩, ⟨⟨false,10786249486⟩,⟨false,10811957425⟩⟩,
        ⟨⟨true,566738110⟩,⟨true,563572639⟩⟩, ⟨⟨false,89258017⟩,⟨false,89658653⟩⟩,
        ⟨⟨true,5462483⟩,⟨true,5411471⟩⟩, ⟨⟨false,872870⟩,⟨false,879473⟩⟩,
        ⟨⟨true,57542⟩,⟨true,56575⟩⟩, ⟨⟨false,9189⟩,⟨false,9462⟩⟩, ⟨⟨true,728⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,824633720832⟩,⟨true,790273982464⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,824633720832⟩,⟨true,790273982464⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z6B0
