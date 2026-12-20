import Discharge.CalEarly.P0Z5D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z5B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z5D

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

private def midA : Iv := ⟨⟨true,161061273600⟩,⟨true,154618822656⟩⟩
private def halfA : Iv := ⟨⟨false,3622497866182⟩,⟨false,3622499549152⟩⟩
private def midB : Iv := ⟨⟨false,7125818645341⟩,⟨false,7132342558164⟩⟩
private def halfB : Iv := ⟨⟨false,3664382052758⟩,⟨false,3664461831671⟩⟩
private def midDiff : Iv := ⟨⟨true,7286961380820⟩,⟨true,7286879918941⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3609869599976⟩,⟨true,3609827430260⟩⟩,
    ⟨⟨false,128620078579⟩,⟨false,128620080814⟩⟩, ⟨⟨true,10012210⟩,⟨true,9611703⟩⟩,
    ⟨⟨true,22855843⟩,⟨true,22855722⟩⟩, ⟨⟨false,11614⟩,⟨false,12101⟩⟩,
    ⟨⟨false,30106⟩,⟨false,30108⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3609823660045⟩,⟨false,3609873446894⟩⟩,
    ⟨⟨false,128639538076⟩,⟨false,128639724420⟩⟩, ⟨⟨false,428673861⟩,⟨false,429042253⟩⟩,
    ⟨⟨true,20324537⟩,⟨true,20320459⟩⟩, ⟨⟨true,477831⟩,⟨true,477480⟩⟩,
    ⟨⟨false,23997⟩,⟨false,24011⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,477995066884⟩,⟨false,478281866149⟩⟩, [
        ⟨⟨false,476124819943⟩,⟨false,476412280863⟩⟩,
        ⟨⟨true,41414150414⟩,⟨true,41366662296⟩⟩, ⟨⟨false,3728510527⟩,⟨false,3734441082⟩⟩,
        ⟨⟨true,348214089⟩,⟨true,347360300⟩⟩, ⟨⟨false,33315697⟩,⟨false,33433183⟩⟩,
        ⟨⟨true,3291327⟩,⟨true,3275621⟩⟩, ⟨⟨false,328820⟩,⟨false,330905⟩⟩,
        ⟨⟨true,33868⟩,⟨true,33572⟩⟩, ⟨⟨false,3462⟩,⟨false,3531⟩⟩, ⟨⟨true,392⟩,⟨true,343⟩⟩,
        ⟨⟨false,17⟩,⟨false,66⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,477995066884⟩,⟨false,478281866149⟩⟩,
        ⟨⟨true,41588424790⟩,⟨true,41540997238⟩⟩, ⟨⟨false,3745225943⟩,⟨false,3751182695⟩⟩,
        ⟨⟨true,349862438⟩,⟨true,349003871⟩⟩, ⟨⟨false,33480716⟩,⟨false,33598902⟩⟩,
        ⟨⟨true,3308279⟩,⟨true,3292477⟩⟩, ⟨⟨false,330569⟩,⟨false,332664⟩⟩,
        ⟨⟨true,34053⟩,⟨true,33756⟩⟩, ⟨⟨false,3480⟩,⟨false,3553⟩⟩, ⟨⟨true,395⟩,⟨true,345⟩⟩,
        ⟨⟨false,18⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1015390740660⟩,⟨false,1015798445389⟩⟩, [
        ⟨⟨false,1013218628514⟩,⟨false,1013628056013⟩⟩,
        ⟨⟨true,56979695708⟩,⟨true,56905467595⟩⟩, ⟨⟨false,4329639318⟩,⟨false,4338037803⟩⟩,
        ⟨⟨true,374609644⟩,⟨true,373573378⟩⟩, ⟨⟨false,34535553⟩,⟨false,34666032⟩⟩,
        ⟨⟨true,3351380⟩,⟨true,3334736⟩⟩, ⟨⟨false,331750⟩,⟨false,333936⟩⟩,
        ⟨⟨true,34048⟩,⟨true,33703⟩⟩, ⟨⟨false,3452⟩,⟨false,3569⟩⟩, ⟨⟨true,424⟩,⟨true,327⟩⟩,
        ⟨⟨false,1⟩,⟨false,98⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1015390740660⟩,⟨false,1015798445389⟩⟩,
        ⟨⟨true,57167099862⟩,⟨true,57092991946⟩⟩, ⟨⟨false,4346966467⟩,⟨false,4355394781⟩⟩,
        ⟨⟨true,376287944⟩,⟨true,375246617⟩⟩, ⟨⟨false,34702051⟩,⟨false,34833252⟩⟩,
        ⟨⟨true,3368407⟩,⟨true,3351668⟩⟩, ⟨⟨false,333503⟩,⟨false,335698⟩⟩,
        ⟨⟨true,34233⟩,⟨true,33887⟩⟩, ⟨⟨false,3470⟩,⟨false,3591⟩⟩, ⟨⟨true,427⟩,⟨true,329⟩⟩,
        ⟨⟨false,2⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1557847488177⟩,⟨false,1558377887360⟩⟩, [
        ⟨⟨false,1555369607011⟩,⟨false,1555902810685⟩⟩,
        ⟨⟨true,41257459985⟩,⟨true,41156583390⟩⟩, ⟨⟨false,4938528010⟩,⟨false,4949440374⟩⟩,
        ⟨⟨true,348045917⟩,⟨true,346823912⟩⟩, ⟨⟨false,35771895⟩,⟨false,35915591⟩⟩,
        ⟨⟨true,3291470⟩,⟨true,3273871⟩⟩, ⟨⟨false,334719⟩,⟨false,337006⟩⟩,
        ⟨⟨true,33916⟩,⟨true,33522⟩⟩, ⟨⟨false,3442⟩,⟨false,3607⟩⟩, ⟨⟨true,440⟩,⟨true,295⟩⟩,
        ⟨⟨true,15⟩,⟨false,130⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1557847488177⟩,⟨false,1558377887360⟩⟩,
        ⟨⟨true,41431498063⟩,⟨true,41330802144⟩⟩, ⟨⟨false,4956475153⟩,⟨false,4967421062⟩⟩,
        ⟨⟨true,349694152⟩,⟨true,348466791⟩⟩, ⟨⟨false,35939892⟩,⟨false,36084332⟩⟩,
        ⟨⟨true,3308420⟩,⟨true,3290725⟩⟩, ⟨⟨false,336476⟩,⟨false,338772⟩⟩,
        ⟨⟨true,34101⟩,⟨true,33704⟩⟩, ⟨⟨false,3460⟩,⟨false,3629⟩⟩, ⟨⟨true,443⟩,⟨true,297⟩⟩,
        ⟨⟨true,14⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049475412520⟩,⟨false,2050302025969⟩⟩, [
        ⟨⟨false,2045071825193⟩,⟨false,2045901946737⟩⟩,
        ⟨⟨false,1313682843⟩,⟨false,1463179359⟩⟩, ⟨⟨false,8777550543⟩,⟨false,8794614329⟩⟩,
        ⟨⟨false,9759899⟩,⟨false,11867677⟩⟩, ⟨⟨false,70100063⟩,⟨false,70365569⟩⟩,
        ⟨⟨false,84368⟩,⟨false,118239⟩⟩, ⟨⟨false,673633⟩,⟨false,678077⟩⟩,
        ⟨⟨false,686⟩,⟨false,1388⟩⟩, ⟨⟨false,7011⟩,⟨false,7247⟩⟩, ⟨⟨true,87⟩,⟨false,108⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049475412520⟩,⟨false,2050302025969⟩⟩,
        ⟨⟨false,1319225548⟩,⟨false,1468475812⟩⟩, ⟨⟨false,8812719471⟩,⟨false,8829847435⟩⟩,
        ⟨⟨false,9805515⟩,⟨false,11923618⟩⟩, ⟨⟨false,70438147⟩,⟨false,70705117⟩⟩,
        ⟨⟨false,84794⟩,⟨false,118859⟩⟩, ⟨⟨false,677192⟩,⟨false,681654⟩⟩,
        ⟨⟨false,689⟩,⟨false,1396⟩⟩, ⟨⟨false,7048⟩,⟨false,7291⟩⟩, ⟨⟨true,86⟩,⟨false,108⟩⟩,
        ⟨⟨false,6⟩,⟨false,200⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,925923276163⟩,⟨false,926507117478⟩⟩, [
        ⟨⟨false,922139328988⟩,⟨false,922726196734⟩⟩,
        ⟨⟨true,82070119340⟩,⟨true,81967588756⟩⟩, ⟨⟨false,7539407541⟩,⟨false,7555412996⟩⟩,
        ⟨⟨true,717115167⟩,⟨true,714830774⟩⟩, ⟨⟨false,69567738⟩,⟨false,69877805⟩⟩,
        ⟨⟨true,6961933⟩,⟨true,6921032⟩⟩, ⟨⟨false,701265⟩,⟨false,706589⟩⟩,
        ⟨⟨true,72837⟩,⟨true,72128⟩⟩, ⟨⟨false,7499⟩,⟨false,7618⟩⟩, ⟨⟨true,823⟩,⟨true,771⟩⟩,
        ⟨⟨false,62⟩,⟨false,111⟩⟩, ⟨⟨true,37⟩,⟨false,11⟩⟩], [
        ⟨⟨false,925923276163⟩,⟨false,926507117478⟩⟩,
        ⟨⟨true,82429186456⟩,⟨true,82326232608⟩⟩, ⟨⟨false,7574314875⟩,⟨false,7590404673⟩⟩,
        ⟨⟨true,720601612⟩,⟨true,718303958⟩⟩, ⟨⟨false,69919698⟩,⟨false,70231663⟩⟩,
        ⟨⟨true,6998407⟩,⟨true,6957243⟩⟩, ⟨⟨false,705036⟩,⟨false,710394⟩⟩,
        ⟨⟨true,73238⟩,⟨true,72524⟩⟩, ⟨⟨false,7542⟩,⟨false,7660⟩⟩, ⟨⟨true,826⟩,⟨true,775⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1599651849950⟩,⟨false,1600387917707⟩⟩, [
        ⟨⟨false,1595442176095⟩,⟨false,1596181511642⟩⟩,
        ⟨⟨true,103217848081⟩,⟨true,103068974102⟩⟩, ⟨⟨false,8388010028⟩,⟨false,8408331686⟩⟩,
        ⟨⟨true,755346043⟩,⟨true,752745062⟩⟩, ⟨⟨false,71362529⟩,⟨false,71694954⟩⟩,
        ⟨⟨true,7051631⟩,⟨true,7009151⟩⟩, ⟨⟨false,705684⟩,⟨false,711154⟩⟩,
        ⟨⟨true,73097⟩,⟨true,72338⟩⟩, ⟨⟨false,7492⟩,⟨false,7659⟩⟩, ⟨⟨true,855⟩,⟨true,755⟩⟩,
        ⟨⟨false,46⟩,⟨false,143⟩⟩, ⟨⟨true,69⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1599651849950⟩,⟨false,1600387917707⟩⟩,
        ⟨⟨true,103595997511⟩,⟨true,103446630404⟩⟩, ⟨⟨false,8423817507⟩,⟨false,8444230310⟩⟩,
        ⟨⟨true,758877237⟩,⟨true,756262459⟩⟩, ⟨⟨false,71716716⟩,⟨false,72051079⟩⟩,
        ⟨⟨true,7088222⟩,⟨true,7045476⟩⟩, ⟨⟨false,709460⟩,⟨false,714966⟩⟩,
        ⟨⟨true,73498⟩,⟨true,72735⟩⟩, ⟨⟨false,7535⟩,⟨false,7701⟩⟩, ⟨⟨true,858⟩,⟨true,759⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2038695543871⟩,⟨false,2039532116249⟩⟩, [
        ⟨⟨false,2034268725866⟩,⟨false,2035108783894⟩⟩,
        ⟨⟨true,91564471482⟩,⟨true,91384735664⟩⟩, ⟨⟨false,8820964010⟩,⟨false,8843096061⟩⟩,
        ⟨⟨true,736946243⟩,⟨true,734215812⟩⟩, ⟨⟨false,72203361⟩,⟨false,72544844⟩⟩,
        ⟨⟨true,7011448⟩,⟨true,6968314⟩⟩, ⟨⟨false,707647⟩,⟨false,713196⟩⟩,
        ⟨⟨true,73017⟩,⟨true,72210⟩⟩, ⟨⟨false,7479⟩,⟨false,7694⟩⟩, ⟨⟨true,871⟩,⟨true,723⟩⟩,
        ⟨⟨false,30⟩,⟨false,175⟩⟩, ⟨⟨true,85⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2038695543871⟩,⟨false,2039532116249⟩⟩,
        ⟨⟨true,91933365145⟩,⟨true,91753173108⟩⟩, ⟨⟨false,8857193379⟩,⟨false,8879418654⟩⟩,
        ⟨⟨true,740457258⟩,⟨true,737712855⟩⟩, ⟨⟨false,72558544⟩,⟨false,72901979⟩⟩,
        ⟨⟨true,7047988⟩,⟨true,7004588⟩⟩, ⟨⟨false,711426⟩,⟨false,717012⟩⟩,
        ⟨⟨true,73418⟩,⟨true,72607⟩⟩, ⟨⟨false,7522⟩,⟨false,7736⟩⟩, ⟨⟨true,874⟩,⟨true,727⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2294927683320⟩,⟨false,2295937126505⟩⟩, [
        ⟨⟨false,2289541896575⟩,⟨false,2290555361427⟩⟩,
        ⟨⟨true,69897135347⟩,⟨true,69688011937⟩⟩, ⟨⟨false,10732458619⟩,⟨false,10758130142⟩⟩,
        ⟨⟨true,562175110⟩,⟨true,559019458⟩⟩, ⟨⟨false,88698949⟩,⟨false,89097874⟩⟩,
        ⟨⟨true,5410904⟩,⟨true,5360140⟩⟩, ⟨⟨false,866612⟩,⟨false,873185⟩⟩,
        ⟨⟨true,56930⟩,⟨true,55964⟩⟩, ⟨⟨false,9117⟩,⟨false,9387⟩⟩, ⟨⟨true,722⟩,⟨true,524⟩⟩,
        ⟨⟨false,27⟩,⟨false,221⟩⟩, ⟨⟨true,101⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2294927683320⟩,⟨false,2295937126505⟩⟩,
        ⟨⟨true,70178333574⟩,⟨true,69968759410⟩⟩, ⟨⟨false,10776970487⟩,⟨false,10802734468⟩⟩,
        ⟨⟨true,564882651⟩,⟨true,561711569⟩⟩, ⟨⟨false,89133932⟩,⟨false,89535104⟩⟩,
        ⟨⟨true,5439359⟩,⟨true,5388291⟩⟩, ⟨⟨false,871225⟩,⟨false,877835⟩⟩,
        ⟨⟨true,57243⟩,⟨true,56271⟩⟩, ⟨⟨false,9169⟩,⟨false,9439⟩⟩, ⟨⟨true,725⟩,⟨true,527⟩⟩,
        ⟨⟨false,29⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,858993459200⟩,⟨true,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,858993459200⟩,⟨true,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z5B1
