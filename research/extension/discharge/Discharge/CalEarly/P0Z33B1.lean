import Discharge.CalEarly.P0Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z33B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z33D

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

private def midA : Iv := ⟨⟨false,201326592000⟩,⟨false,202937204736⟩⟩
private def halfA : Iv := ⟨⟨false,3622511623953⟩,⟨false,3622512162764⟩⟩
private def midB : Iv := ⟨⟨false,7492625581848⟩,⟨false,7494256798192⟩⟩
private def halfB : Iv := ⟨⟨false,3668787365894⟩,⟨false,3668807430694⟩⟩
private def midDiff : Iv := ⟨⟨true,7291319593456⟩,⟨true,7291298989848⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612332531392⟩,⟨true,3612320904265⟩⟩,
    ⟨⟨false,128620061898⟩,⟨false,128620062617⟩⟩, ⟨⟨false,12515105⟩,⟨false,12615238⟩⟩,
    ⟨⟨true,22854888⟩,⟨true,22854846⟩⟩, ⟨⟨true,15246⟩,⟨true,15122⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨false,17⟩,⟨false,19⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612320906210⟩,⟨false,3612332534285⟩⟩,
    ⟨⟨false,128649333221⟩,⟨false,128649380841⟩⟩, ⟨⟨false,449318398⟩,⟨false,449410587⟩⟩,
    ⟨⟨true,20097335⟩,⟨true,20096306⟩⟩, ⟨⟨true,496757⟩,⟨true,496664⟩⟩,
    ⟨⟨false,23495⟩,⟨false,23502⟩⟩, ⟨⟨false,540⟩,⟨false,544⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,493678644368⟩,⟨false,493763482054⟩⟩, [
        ⟨⟨false,491743898600⟩,⟨false,491829145542⟩⟩,
        ⟨⟨true,42789844924⟩,⟨true,42773994032⟩⟩, ⟨⟨false,3859421117⟩,⟨false,3861426664⟩⟩,
        ⟨⟨true,360283626⟩,⟨true,359888241⟩⟩, ⟨⟨false,34544043⟩,⟨false,34609389⟩⟩,
        ⟨⟨true,3408376⟩,⟨true,3398545⟩⟩, ⟨⟨false,341336⟩,⟨false,342757⟩⟩,
        ⟨⟨true,35086⟩,⟨true,34862⟩⟩, ⟨⟨false,3599⟩,⟨false,3660⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,493678644368⟩,⟨false,493763482054⟩⟩,
        ⟨⟨true,42970264908⟩,⟨true,42954512293⟩⟩, ⟨⟨false,3876741115⟩,⟨false,3878769044⟩⟩,
        ⟨⟨true,361991578⟩,⟨true,361592507⟩⟩, ⟨⟨false,34715251⟩,⟨false,34781138⟩⟩,
        ⟨⟨true,3425951⟩,⟨true,3416038⟩⟩, ⟨⟨false,343146⟩,⟨false,344582⟩⟩,
        ⟨⟨true,35276⟩,⟨true,35054⟩⟩, ⟨⟨false,3616⟩,⟨false,3679⟩⟩, ⟨⟨true,406⟩,⟨true,358⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1036889578581⟩,⟨false,1037019243680⟩⟩, [
        ⟨⟨false,1034648228808⟩,⟨false,1034779012858⟩⟩,
        ⟨⟨true,58571706928⟩,⟨true,58547467011⟩⟩, ⟨⟨false,4470854533⟩,⟨false,4474365440⟩⟩,
        ⟨⟨true,387109118⟩,⟨true,386584957⟩⟩, ⟨⟨false,35787543⟩,⟨false,35862860⟩⟩,
        ⟨⟨true,3469447⟩,⟨true,3458849⟩⟩, ⟨⟨false,344327⟩,⟨false,345838⟩⟩,
        ⟨⟨true,35269⟩,⟨true,34996⟩⟩, ⟨⟨false,3589⟩,⟨false,3698⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1036889578581⟩,⟨false,1037019243680⟩⟩,
        ⟨⟨true,58765487445⟩,⟨true,58741401016⟩⟩, ⟨⟨false,4488797357⟩,⟨false,4492334237⟩⟩,
        ⟨⟨true,388847567⟩,⟨true,388319451⟩⟩, ⟨⟨false,35960258⟩,⟨false,36036138⟩⟩,
        ⟨⟨true,3487101⟩,⟨true,3476419⟩⟩, ⟨⟨false,346141⟩,⟨false,347667⟩⟩,
        ⟨⟨true,35459⟩,⟨true,35189⟩⟩, ⟨⟨false,3606⟩,⟨false,3717⟩⟩, ⟨⟨true,438⟩,⟨true,342⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1573618566990⟩,⟨false,1573792008316⟩⟩, [
        ⟨⟨false,1571076543508⟩,⟨false,1571251792306⟩⟩,
        ⟨⟨true,43065423088⟩,⟨true,43032450246⟩⟩, ⟨⟨false,5070477439⟩,⟨false,5075449688⟩⟩,
        ⟨⟨true,360970256⟩,⟨true,360320817⟩⟩, ⟨⟨false,37003600⟩,⟨false,37088625⟩⟩,
        ⟨⟨true,3410530⟩,⟨true,3399186⟩⟩, ⟨⟨false,347248⟩,⟨false,348846⟩⟩,
        ⟨⟨true,35138⟩,⟨true,34817⟩⟩, ⟨⟨false,3579⟩,⟨false,3736⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1573618566990⟩,⟨false,1573792008316⟩⟩,
        ⟨⟨true,43246068440⟩,⟨true,43213303089⟩⟩, ⟨⟨false,5089029357⟩,⟨false,5094031047⟩⟩,
        ⟨⟨true,362679171⟩,⟨true,362025521⟩⟩, ⟨⟨false,37177786⟩,⟨false,37263393⟩⟩,
        ⟨⟨true,3428109⟩,⟨true,3416681⟩⟩, ⟨⟨false,349065⟩,⟨false,350680⟩⟩,
        ⟨⟨true,35328⟩,⟨true,35010⟩⟩, ⟨⟨false,3596⟩,⟨false,3755⟩⟩, ⟨⟨true,454⟩,⟨true,310⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049834454370⟩,⟨false,2050088470713⟩⟩, [
        ⟨⟨false,2045431210190⟩,⟨false,2045687399160⟩⟩,
        ⟨⟨true,1863144121⟩,⟨true,1814573362⟩⟩, ⟨⟨false,8783303933⟩,⟨false,8790151873⟩⟩,
        ⟨⟨true,15144054⟩,⟨true,14122096⟩⟩, ⟨⟨false,70165926⟩,⟨false,70312807⟩⟩,
        ⟨⟨true,150534⟩,⟨true,129860⟩⟩, ⟨⟨false,674454⟩,⟨false,677407⟩⟩,
        ⟨⟨true,1736⟩,⟨true,1201⟩⟩, ⟨⟨false,7021⟩,⟨false,7238⟩⟩, ⟨⟨true,115⟩,⟨false,79⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049834454370⟩,⟨false,2050088470713⟩⟩,
        ⟨⟨true,1870329194⟩,⟨true,1822056474⟩⟩, ⟨⟨false,8818484678⟩,⟨false,8825379774⟩⟩,
        ⟨⟨true,15218178⟩,⟨true,14188537⟩⟩, ⟨⟨false,70504228⟩,⟨false,70652213⟩⟩,
        ⟨⟨true,151352⟩,⟨true,130513⟩⟩, ⟨⟨false,678003⟩,⟨false,680987⟩⟩,
        ⟨⟨true,1746⟩,⟨true,1213⟩⟩, ⟨⟨false,7058⟩,⟨false,7279⟩⟩, ⟨⟨true,112⟩,⟨false,81⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,958307794083⟩,⟨false,958465971730⟩⟩, [
        ⟨⟨false,954382716006⟩,⟨false,954542931418⟩⟩,
        ⟨⟨true,85000601779⟩,⟨true,84967526629⟩⟩, ⟨⟨false,7826498566⟩,⟨false,7833438090⟩⟩,
        ⟨⟨true,744178258⟩,⟨true,742985328⟩⟩, ⟨⟨false,72387005⟩,⟨false,72570034⟩⟩,
        ⟨⟨true,7234669⟩,⟨true,7208337⟩⟩, ⟨⟨false,730977⟩,⟨false,734640⟩⟩,
        ⟨⟨true,75761⟩,⟨true,75238⟩⟩, ⟨⟨false,7830⟩,⟨false,7927⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,958307794083⟩,⟨false,958465971730⟩⟩,
        ⟨⟨true,85373495762⟩,⟨true,85340022939⟩⟩, ⟨⟨false,7862794590⟩,⟨false,7869804117⟩⟩,
        ⟨⟨true,747803841⟩,⟨true,746600159⟩⟩, ⟨⟨false,72753628⟩,⟨false,72938195⟩⟩,
        ⟨⟨true,7272632⟩,⟨true,7246083⟩⟩, ⟨⟨false,734911⟩,⟨false,738602⟩⟩,
        ⟨⟨true,76177⟩,⟨true,75651⟩⟩, ⟨⟨false,7873⟩,⟨false,7971⟩⟩, ⟨⟨true,860⟩,⟨true,811⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1640216925488⟩,⟨false,1640422997362⟩⟩, [
        ⟨⟨false,1635858643259⟩,⟨false,1636065923884⟩⟩,
        ⟨⟨true,106484337158⟩,⟨true,106431928067⟩⟩, ⟨⟨false,8691912723⟩,⟨false,8701575764⟩⟩,
        ⟨⟨true,783138980⟩,⟨true,781721687⟩⟩, ⟨⟨false,74223429⟩,⟨false,74423502⟩⟩,
        ⟨⟨true,7326218⟩,⟨true,7298615⟩⟩, ⟨⟨false,735514⟩,⟨false,739300⟩⟩,
        ⟨⟨true,76024⟩,⟨true,75453⟩⟩, ⟨⟨false,7823⟩,⟨false,7968⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1640216925488⟩,⟨false,1640422997362⟩⟩,
        ⟨⟨true,106876708320⟩,⟨true,106823818476⟩⟩, ⟨⟨false,8729128384⟩,⟨false,8738868249⟩⟩,
        ⟨⟨true,786810310⟩,⟨true,785381744⟩⟩, ⟨⟨false,74592332⟩,⟨false,74793985⟩⟩,
        ⟨⟨true,7364300⟩,⟨true,7336480⟩⟩, ⟨⟨false,739454⟩,⟨false,743268⟩⟩,
        ⟨⟨true,76441⟩,⟨true,75866⟩⟩, ⟨⟨false,7866⟩,⟨false,8012⟩⟩, ⟨⟨true,892⟩,⟨true,795⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2074736699033⟩,⟨false,2074984476134⟩⟩, [
        ⟨⟨false,2070165320022⟩,⟨false,2070414173662⟩⟩,
        ⟨⟨true,95002724711⟩,⟨true,94936921088⟩⟩, ⟨⟨false,9117593874⟩,⟨false,9128132073⟩⟩,
        ⟨⟨true,765071329⟩,⟨true,763576481⟩⟩, ⟨⟨false,75048378⟩,⟨false,75254561⟩⟩,
        ⟨⟨true,7286819⟩,⟨true,7258729⟩⟩, ⟨⟨false,737438⟩,⟨false,741292⟩⟩,
        ⟨⟨true,75946⟩,⟨true,75327⟩⟩, ⟨⟨false,7810⟩,⟨false,8003⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2074736699033⟩,⟨false,2074984476134⟩⟩,
        ⟨⟨true,95386022360⟩,⟨true,95319768671⟩⟩, ⟨⟨false,9155222823⟩,⟨false,9165839766⟩⟩,
        ⟨⟨true,768722902⟩,⟨true,767216631⟩⟩, ⟨⟨false,75418258⟩,⟨false,75626031⟩⟩,
        ⟨⟨true,7324850⟩,⟨true,7296546⟩⟩, ⟨⟨false,741380⟩,⟨false,745264⟩⟩,
        ⟨⟨true,76363⟩,⟨true,75740⟩⟩, ⟨⟨false,7853⟩,⟨false,8047⟩⟩, ⟨⟨true,908⟩,⟨true,763⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2322680120230⟩,⟨false,2322987215090⟩⟩, [
        ⟨⟨false,2317183582915⟩,⟨false,2317491995183⟩⟩,
        ⟨⟨true,74060209248⟩,⟨true,73984301900⟩⟩, ⟨⟨false,10963141333⟩,⟨false,10974768301⟩⟩,
        ⟨⟨true,596490189⟩,⟨true,594863602⟩⟩, ⟨⟨false,90946864⟩,⟨false,91176383⟩⟩,
        ⟨⟨true,5745230⟩,⟨true,5713426⟩⟩, ⟨⟨false,890466⟩,⟨false,894894⟩⟩,
        ⟨⟨true,60464⟩,⟨true,59741⟩⟩, ⟨⟨false,9383⟩,⟨false,9630⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2322680120230⟩,⟨false,2322987215090⟩⟩,
        ⟨⟨true,74358983363⟩,⟨true,74282639505⟩⟩, ⟨⟨false,11008746869⟩,⟨false,11020447952⟩⟩,
        ⟨⟨true,599368417⟩,⟨true,597729760⟩⟩, ⟨⟨false,91393511⟩,⟨false,91624799⟩⟩,
        ⟨⟨true,5775490⟩,⟨true,5743441⟩⟩, ⟨⟨false,895209⟩,⟨false,899672⟩⟩,
        ⟨⟨true,60799⟩,⟨true,60070⟩⟩, ⟨⟨false,9438⟩,⟨false,9682⟩⟩, ⟨⟨true,766⟩,⟨true,572⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,1073741824000⟩,⟨false,1082331758592⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1073741824000⟩,⟨false,1082331758592⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z33B1
