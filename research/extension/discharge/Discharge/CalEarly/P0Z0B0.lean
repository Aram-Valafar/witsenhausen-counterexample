import Discharge.CalEarly.P0Z0D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z0B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z0D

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

private def midA : Iv := ⟨⟨true,206158430208⟩,⟨true,202937204736⟩⟩
private def halfA : Iv := ⟨⟨false,3622512162755⟩,⟨false,3622513253254⟩⟩
private def midB : Iv := ⟨⟨false,7080203840727⟩,⟨false,7083466299387⟩⟩
private def halfB : Iv := ⟨⟨false,3663850108178⟩,⟨false,3663890250870⟩⟩
private def midDiff : Iv := ⟨⟨true,7286403504123⟩,⟨true,7286362270935⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609555024253⟩,⟨true,3609534186460⟩⟩,
    ⟨⟨false,128620060455⟩,⟨false,128620061906⟩⟩, ⟨⟨true,12815475⟩,⟨true,12615212⟩⟩,
    ⟨⟨true,22854851⟩,⟨true,22854771⟩⟩, ⟨⟨false,15242⟩,⟨false,15487⟩⟩,
    ⟨⟨false,30103⟩,⟨false,30106⟩⟩, ⟨⟨true,19⟩,⟨true,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609531764111⟩,⟨false,3609557465752⟩⟩,
    ⟨⟨false,128638450587⟩,⟨false,128638545931⟩⟩, ⟨⟨false,426093868⟩,⟨false,426278248⟩⟩,
    ⟨⟨true,20352446⟩,⟨true,20350398⟩⟩, ⟨⟨true,475228⟩,⟨true,475049⟩⟩,
    ⟨⟨false,24063⟩,⟨false,24073⟩⟩, ⟨⟨false,520⟩,⟨false,524⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,476079303427⟩,⟨false,476228150351⟩⟩, [
        ⟨⟨false,474218653094⟩,⟨false,474367925587⟩⟩,
        ⟨⟨true,41211796774⟩,⟨true,41186049750⟩⟩, ⟨⟨false,3710995558⟩,⟨false,3714138037⟩⟩,
        ⟨⟨true,346144890⟩,⟨true,345623642⟩⟩, ⟨⟨false,33140009⟩,⟨false,33218925⟩⟩,
        ⟨⟨true,3268803⟩,⟨true,3257534⟩⟩, ⟨⟨false,326931⟩,⟨false,328505⟩⟩,
        ⟨⟨true,33610⟩,⟨true,33372⟩⟩, ⟨⟨false,3440⟩,⟨false,3502⟩⟩, ⟨⟨true,388⟩,⟨true,338⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,476079303427⟩,⟨false,476228150351⟩⟩,
        ⟨⟨true,41385108156⟩,⟨true,41359439793⟩⟩, ⟨⟨false,3727616120⟩,⟨false,3730779011⟩⟩,
        ⟨⟨true,347782606⟩,⟨true,347257485⟩⟩, ⟨⟨false,33304017⟩,⟨false,33383505⟩⟩,
        ⟨⟨true,3285638⟩,⟨true,3274281⟩⟩, ⟨⟨false,328664⟩,⟨false,330254⟩⟩,
        ⟨⟨true,33793⟩,⟨true,33553⟩⟩, ⟨⟨false,3458⟩,⟨false,3523⟩⟩, ⟨⟨true,391⟩,⟨true,340⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1012757051511⟩,⟨false,1012975290275⟩⟩, [
        ⟨⟨false,1010595771803⟩,⟨false,1010815233902⟩⟩,
        ⟨⟨true,56725789643⟩,⟨true,56685776369⟩⟩, ⟨⟨false,4310268119⟩,⟨false,4315177133⟩⟩,
        ⟨⟨true,372406908⟩,⟨true,371743178⟩⟩, ⟨⟨false,34354980⟩,⟨false,34444587⟩⟩,
        ⟨⟨true,3328462⟩,⟨true,3316389⟩⟩, ⟨⟨false,329849⟩,⟨false,331512⟩⟩,
        ⟨⟨true,33789⟩,⟨true,33503⟩⟩, ⟨⟨false,3430⟩,⟨false,3540⟩⟩, ⟨⟨true,420⟩,⟨true,322⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1012757051511⟩,⟨false,1012975290275⟩⟩,
        ⟨⟨true,56912176062⟩,⟨true,56872296961⟩⟩, ⟨⟨false,4327497451⟩,⟨false,4332430392⟩⟩,
        ⟨⟨true,374074402⟩,⟨true,373406530⟩⟩, ⟨⟨false,34520461⟩,⟨false,34610654⟩⟩,
        ⟨⟨true,3345370⟩,⟨true,3333212⟩⟩, ⟨⟨false,331586⟩,⟨false,333267⟩⟩,
        ⟨⟨true,33972⟩,⟨true,33684⟩⟩, ⟨⟨false,3448⟩,⟨false,3561⟩⟩, ⟨⟨true,423⟩,⟨true,324⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1555994013103⟩,⟨false,1556283125591⟩⟩, [
        ⟨⟨false,1553525972877⟩,⟨false,1553817129802⟩⟩,
        ⟨⟨true,40951272142⟩,⟨true,40897265444⟩⟩, ⟨⟨false,4921747339⟩,⟨false,4928473090⟩⟩,
        ⟨⟨true,345708063⟩,⟨true,344897911⟩⟩, ⟨⟨false,35598582⟩,⟨false,35699170⟩⟩,
        ⟨⟨true,3268154⟩,⟨true,3255255⟩⟩, ⟨⟨false,332840⟩,⟨false,334597⟩⟩,
        ⟨⟨true,33655⟩,⟨true,33320⟩⟩, ⟨⟨false,3420⟩,⟨false,3578⟩⟩, ⟨⟨true,436⟩,⟨true,290⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1555994013103⟩,⟨false,1556283125591⟩⟩,
        ⟨⟨true,41124236550⟩,⟨true,41070420812⟩⟩, ⟨⟨false,4939599780⟩,⟨false,4946353091⟩⟩,
        ⟨⟨true,347345314⟩,⟨true,346530748⟩⟩, ⟨⟨false,35765573⟩,⟨false,35866766⟩⟩,
        ⟨⟨true,3284986⟩,⟨true,3272000⟩⟩, ⟨⟨false,334581⟩,⟨false,336356⟩⟩,
        ⟨⟨true,33837⟩,⟨true,33500⟩⟩, ⟨⟨false,3438⟩,⟨false,3599⟩⟩, ⟨⟨true,439⟩,⟨true,292⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049743506058⟩,⟨false,2050188407674⟩⟩, [
        ⟨⟨false,2045340064403⟩,⟨false,2045787482228⟩⟩,
        ⟨⟨false,1829036081⟩,⟨false,1909440770⟩⟩, ⟨⟨false,8781754347⟩,⟨false,8791804635⟩⟩,
        ⟨⟨false,14236064⟩,⟨false,15596749⟩⟩, ⟨⟨false,70148082⟩,⟨false,70331841⟩⟩,
        ⟨⟨false,130929⟩,⟨false,155699⟩⟩, ⟨⟨false,674229⟩,⟨false,677638⟩⟩,
        ⟨⟨false,1213⟩,⟨false,1798⟩⟩, ⟨⟨false,7019⟩,⟨false,7240⟩⟩, ⟨⟨true,79⟩,⟨false,115⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049743506058⟩,⟨false,2050188407674⟩⟩,
        ⟨⟨false,1836650684⟩,⟨false,1916778461⟩⟩, ⟨⟨false,8816932573⟩,⟨false,8827035638⟩⟩,
        ⟨⟨false,14303647⟩,⟨false,15672858⟩⟩, ⟨⟨false,70486337⟩,⟨false,70671299⟩⟩,
        ⟨⟨false,131603⟩,⟨false,156537⟩⟩, ⟨⟨false,677785⟩,⟨false,681224⟩⟩,
        ⟨⟨false,1222⟩,⟨false,1808⟩⟩, ⟨⟨false,7054⟩,⟨false,7282⟩⟩, ⟨⟨true,81⟩,⟨false,114⟩⟩,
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
    ⟨true, ⟨⟨false,921984336889⟩,⟨false,922281848253⟩⟩, [
        ⟨⟨false,918216133174⟩,⟨false,918516084997⟩⟩,
        ⟨⟨true,81698450522⟩,⟨true,81642958192⟩⟩, ⟨⟨false,7511659849⟩,⟨false,7521486382⟩⟩,
        ⟨⟨true,713929077⟩,⟨true,712396845⟩⟩, ⟨⟨false,69350149⟩,⟨false,69571503⟩⟩,
        ⟨⟨true,6931920⟩,⟨true,6901343⟩⟩, ⟨⟨false,699471⟩,⟨false,703605⟩⟩,
        ⟨⟨true,72535⟩,⟨true,71966⟩⟩, ⟨⟨false,7484⟩,⟨false,7587⟩⟩, ⟨⟨true,819⟩,⟨true,770⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,921984336889⟩,⟨false,922281848253⟩⟩,
        ⟨⟨true,82056089213⟩,⟨true,82000214532⟩⟩, ⟨⟨false,7546442204⟩,⟨false,7556340535⟩⟩,
        ⟨⟨true,717402039⟩,⟨true,715858608⟩⟩, ⟨⟨false,69701060⟩,⟨false,69924018⟩⟩,
        ⟨⟨true,6968257⟩,⟨true,6937456⟩⟩, ⟨⟨false,703235⟩,⟨false,707398⟩⟩,
        ⟨⟨true,72934⟩,⟨true,72363⟩⟩, ⟨⟨false,7525⟩,⟨false,7631⟩⟩, ⟨⟨true,824⟩,⟨true,774⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1594706490449⟩,⟨false,1595083253571⟩⟩, [
        ⟨⟨false,1590513113115⟩,⟨false,1590892217399⟩⟩,
        ⟨⟨true,102812890188⟩,⟨true,102728992787⟩⟩, ⟨⟨false,8360033921⟩,⟨false,8373102334⟩⟩,
        ⟨⟨true,752106683⟩,⟨true,750321122⟩⟩, ⟨⟨false,71146450⟩,⟨false,71386445⟩⟩,
        ⟨⟨true,7021526⟩,⟨true,6989590⟩⟩, ⟨⟨false,703899⟩,⟨false,708167⟩⟩,
        ⟨⟨true,72794⟩,⟨true,72177⟩⟩, ⟨⟨false,7477⟩,⟨false,7628⟩⟩, ⟨⟨true,851⟩,⟨true,754⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1594706490449⟩,⟨false,1595083253571⟩⟩,
        ⟨⟨true,103189603366⟩,⟨true,103105247813⟩⟩, ⟨⟨false,8395716347⟩,⟨false,8408863163⟩⟩,
        ⟨⟨true,755624394⟩,⟨true,753827122⟩⟩, ⟨⟨false,71499588⟩,⟨false,71741224⟩⟩,
        ⟨⟨true,7057980⟩,⟨true,7025817⟩⟩, ⟨⟨false,707670⟩,⟨false,711967⟩⟩,
        ⟨⟨true,73194⟩,⟨true,72574⟩⟩, ⟨⟨false,7518⟩,⟨false,7672⟩⟩, ⟨⟨true,856⟩,⟨true,758⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2034364907628⟩,⟨false,2034800822148⟩⟩, [
        ⟨⟨false,2029954348744⟩,⟨false,2030392595464⟩⟩,
        ⟨⟨true,91143681492⟩,⟨true,91040152146⟩⟩, ⟨⟨false,8793577869⟩,⟨false,8807879758⟩⟩,
        ⟨⟨true,733683888⟩,⟨true,731800435⟩⟩, ⟨⟨false,71988189⟩,⟨false,72235474⟩⟩,
        ⟨⟨true,6981305⟩,⟨true,6948820⟩⟩, ⟨⟨false,705863⟩,⟨false,710205⟩⟩,
        ⟨⟨true,72714⟩,⟨true,72049⟩⟩, ⟨⟨false,7464⟩,⟨false,7663⟩⟩, ⟨⟨true,867⟩,⟨true,722⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2034364907628⟩,⟨false,2034800822148⟩⟩,
        ⟨⟨true,91511136903⟩,⟨true,91407183083⟩⟩, ⟨⟨false,8829682226⟩,⟨false,8844064539⟩⟩,
        ⟨⟨true,737181417⟩,⟨true,735286096⟩⟩, ⟨⟨false,72342325⟩,⟨false,72591259⟩⟩,
        ⟨⟨true,7017709⟩,⟨true,6984996⟩⟩, ⟨⟨false,709638⟩,⟨false,714009⟩⟩,
        ⟨⟨true,73114⟩,⟨true,72446⟩⟩, ⟨⟨false,7505⟩,⟨false,7707⟩⟩, ⟨⟨true,872⟩,⟨true,726⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2291735880217⟩,⟨false,2292268823994⟩⟩, [
        ⟨⟨false,2286362653614⟩,⟨false,2286898293534⟩⟩,
        ⟨⟨true,69380986677⟩,⟨true,69260348912⟩⟩, ⟨⟨false,10713409918⟩,⟨false,10729685545⟩⟩,
        ⟨⟨true,558158207⟩,⟨true,556033075⟩⟩, ⟨⟨false,88554118⟩,⟨false,88837941⟩⟩,
        ⟨⟨true,5374040⟩,⟨true,5336289⟩⟩, ⟨⟨false,865483⟩,⟨false,870580⟩⟩,
        ⟨⟨true,56561⟩,⟨true,55769⟩⟩, ⟨⟨false,9110⟩,⟨false,9361⟩⟩, ⟨⟨true,718⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2291735880217⟩,⟨false,2292268823994⟩⟩,
        ⟨⟨true,69660410491⟩,⟨true,69539361798⟩⟩, ⟨⟨false,10757828216⟩,⟨false,10774180643⟩⟩,
        ⟨⟨true,560849284⟩,⟨true,558711225⟩⟩, ⟨⟨false,88988350⟩,⟨false,89274049⟩⟩,
        ⟨⟨true,5402329⟩,⟨true,5364322⟩⟩, ⟨⟨false,870095⟩,⟨false,875224⟩⟩,
        ⟨⟨true,56876⟩,⟨true,56079⟩⟩, ⟨⟨false,9160⟩,⟨false,9411⟩⟩, ⟨⟨true,722⟩,⟨true,526⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,1099511627776⟩,⟨true,1082331758592⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1099511627776⟩,⟨true,1082331758592⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z0B0
