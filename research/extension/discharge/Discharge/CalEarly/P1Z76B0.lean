import Discharge.CalEarly.P1Z76D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z76B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z76D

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

private def midA : Iv := ⟨⟨false,7448586020821⟩,⟨false,7450217003361⟩⟩
private def halfA : Iv := ⟨⟨false,3668247273614⟩,⟨false,3668267220529⟩⟩
private def midB : Iv := ⟨⟨false,14918749946420⟩,⟨false,14920440004993⟩⟩
private def halfB : Iv := ⟨⟨false,3801916651979⟩,⟨false,3801955781107⟩⟩
private def midDiff : Iv := ⟨⟨true,7470223001634⟩,⟨true,7470163925597⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710813130558⟩,⟨true,3710779359625⟩⟩,
    ⟨⟨false,128648062409⟩,⟨false,128648109020⟩⟩, ⟨⟨false,446849341⟩,⟨false,446941444⟩⟩,
    ⟨⟨true,20124840⟩,⟨true,20123816⟩⟩, ⟨⟨true,494484⟩,⟨true,494393⟩⟩,
    ⟨⟨false,23555⟩,⟨false,23562⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710780321082⟩,⟨false,3710812182923⟩⟩,
    ⟨⟨false,129451421714⟩,⟨false,129451775050⟩⟩, ⟨⟨false,829395038⟩,⟨false,829474780⟩⟩,
    ⟨⟨true,15606553⟩,⟨true,15605710⟩⟩, ⟨⟨true,780510⟩,⟨true,780454⟩⟩,
    ⟨⟨false,14805⟩,⟨false,14810⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954353455723⟩,⟨false,954511273424⟩⟩, [
        ⟨⟨false,950445572966⟩,⟨false,950607174212⟩⟩,
        ⟨⟨true,84638280701⟩,⟨true,84586190913⟩⟩, ⟨⟨false,7788767497⟩,⟨false,7799078098⟩⟩,
        ⟨⟨true,740834931⟩,⟨true,739177802⟩⟩, ⟨⟨false,71995964⟩,⟨false,72237564⟩⟩,
        ⟨⟨true,7201000⟩,⟨true,7167560⟩⟩, ⟨⟨false,726665⟩,⟨false,731180⟩⟩,
        ⟨⟨true,75400⟩,⟨true,74774⟩⟩, ⟨⟨false,7777⟩,⟨false,7886⟩⟩, ⟨⟨true,853⟩,⟨true,799⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,954353455723⟩,⟨false,954511273424⟩⟩,
        ⟨⟨true,85009341483⟩,⟨true,84956935579⟩⟩, ⟨⟨false,7824882379⟩,⟨false,7835262519⟩⟩,
        ⟨⟨true,744442176⟩,⟨true,742773641⟩⟩, ⟨⟨false,72360566⟩,⟨false,72603847⟩⟩,
        ⟨⟨true,7238765⟩,⟨true,7205090⟩⟩, ⟨⟨false,730578⟩,⟨false,735122⟩⟩,
        ⟨⟨true,75814⟩,⟨true,75188⟩⟩, ⟨⟨false,7823⟩,⟨false,7932⟩⟩, ⟨⟨true,858⟩,⟨true,805⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1635272288879⟩,⟨false,1635477418599⟩⟩, [
        ⟨⟨false,1630932124093⟩,⟨false,1631140643415⟩⟩,
        ⟨⟨true,106081065411⟩,⟨true,105996036315⟩⟩, ⟨⟨false,8651477040⟩,⟨false,8665364771⟩⟩,
        ⟨⟨true,779707067⟩,⟨true,777774099⟩⟩, ⟨⟨false,73824928⟩,⟨false,74086634⟩⟩,
        ⟨⟨true,7292325⟩,⟨true,7257436⟩⟩, ⟨⟨false,731179⟩,⟨false,735829⟩⟩,
        ⟨⟨true,75663⟩,⟨true,74988⟩⟩, ⟨⟨false,7770⟩,⟨false,7927⟩⟩, ⟨⟨true,885⟩,⟨true,783⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1635272288879⟩,⟨false,1635477418599⟩⟩,
        ⟨⟨true,106471541647⟩,⟨true,106386122380⟩⟩, ⟨⟨false,8688508608⟩,⟨false,8702472665⟩⟩,
        ⟨⟨true,783359909⟩,⟨true,781415000⟩⟩, ⟨⟨false,74191799⟩,⟨false,74455230⟩⟩,
        ⟨⟨true,7330210⟩,⟨true,7295081⟩⟩, ⟨⟨false,735098⟩,⟨false,739777⟩⟩,
        ⟨⟨true,76077⟩,⟨true,75402⟩⟩, ⟨⟨false,7816⟩,⟨false,7973⟩⟩, ⟨⟨true,890⟩,⟨true,789⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070339971947⟩,⟨false,2070586461138⟩⟩, [
        ⟨⟨false,2065786043760⟩,⟨false,2066036021260⟩⟩,
        ⟨⟨true,94578880300⟩,⟨true,94471710462⟩⟩, ⟨⟨false,9078026452⟩,⟨false,9093256162⟩⟩,
        ⟨⟨true,761599913⟩,⟨true,759563275⟩⟩, ⟨⟨false,74651759⟩,⟨false,74921069⟩⟩,
        ⟨⟨true,7252833⟩,⟨true,7217372⟩⟩, ⟨⟨false,733108⟩,⟨false,737833⟩⟩,
        ⟨⟨true,75585⟩,⟨true,74862⟩⟩, ⟨⟨false,7757⟩,⟨false,7962⟩⟩, ⟨⟨true,901⟩,⟨true,751⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2070339971947⟩,⟨false,2070586461138⟩⟩,
        ⟨⟨true,94960254514⟩,⟨true,94852729623⟩⟩, ⟨⟨false,9115472622⟩,⟨false,9130780572⟩⟩,
        ⟨⟨true,765232935⟩,⟨true,763184200⟩⟩, ⟨⟨false,75019608⟩,⟨false,75290648⟩⟩,
        ⟨⟨true,7290669⟩,⟨true,7254968⟩⟩, ⟨⟨false,737028⟩,⟨false,741784⟩⟩,
        ⟨⟨true,75999⟩,⟨true,75275⟩⟩, ⟨⟨false,7803⟩,⟨false,8008⟩⟩, ⟨⟨true,906⟩,⟨true,757⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319278648490⟩,⟨false,2319584394888⟩⟩, [
        ⟨⟨false,2313795183178⟩,⟨false,2314105082221⟩⟩,
        ⟨⟨true,73549523070⟩,⟨true,73427182927⟩⟩, ⟨⟨false,10931462229⟩,⟨false,10948633400⟩⟩,
        ⟨⟨true,592279404⟩,⟨true,589997917⟩⟩, ⟨⟨false,90621475⟩,⟨false,90927952⟩⟩,
        ⟨⟨true,5704220⟩,⟨true,5663408⟩⟩, ⟨⟨false,886843⟩,⟨false,892335⟩⟩,
        ⟨⟨true,60034⟩,⟨true,59178⟩⟩, ⟨⟨false,9341⟩,⟨false,9597⟩⟩, ⟨⟨true,759⟩,⟨true,560⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2319278648490⟩,⟨false,2319584394888⟩⟩,
        ⟨⟨true,73845965382⟩,⟨true,73723302612⟩⟩, ⟨⟨false,10976924178⟩,⟨false,10994168928⟩⟩,
        ⟨⟨true,595135232⟩,⟨true,592840835⟩⟩, ⟨⟨false,91066478⟩,⟨false,91374902⟩⟩,
        ⟨⟨true,5734245⟩,⟨true,5693155⟩⟩, ⟨⟨false,891566⟩,⟨false,897098⟩⟩,
        ⟨⟨true,60364⟩,⟨true,59508⟩⟩, ⟨⟨false,9397⟩,⟨false,9651⟩⟩, ⟨⟨true,762⟩,⟨true,564⟩⟩,
        ⟨⟨false,29⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,2000520966528⟩,⟨false,2001186784988⟩⟩, [
        ⟨⟨false,1991848962840⟩,⟨false,1992510393802⟩⟩,
        ⟨⟨true,182888537712⟩,⟨true,182711134413⟩⟩,
        ⟨⟨false,17290564575⟩,⟨false,17322295586⟩⟩, ⟨⟨true,1685947984⟩,⟨true,1681065795⟩⟩,
        ⟨⟨false,167222053⟩,⟨false,167919369⟩⟩, ⟨⟨true,17050130⟩,⟨true,16954589⟩⟩,
        ⟨⟨false,1746365⟩,⟨false,1759150⟩⟩, ⟨⟨true,183938⟩,⟨true,182227⟩⟩,
        ⟨⟨false,19207⟩,⟨false,19461⟩⟩, ⟨⟨true,2095⟩,⟨true,2027⟩⟩,
        ⟨⟨false,197⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2000520966528⟩,⟨false,2001186784988⟩⟩,
        ⟨⟨true,183733068670⟩,⟨true,183554368315⟩⟩,
        ⟨⟨false,17374454148⟩,⟨false,17406415679⟩⟩, ⟨⟨true,1694489691⟩,⟨true,1689572301⟩⟩,
        ⟨⟨false,168098346⟩,⟨false,168800671⟩⟩, ⟨⟨true,17142274⟩,⟨true,17046043⟩⟩,
        ⟨⟨false,1756013⟩,⟨false,1768892⟩⟩, ⟨⟨true,184975⟩,⟨true,183254⟩⟩,
        ⟨⟨false,19319⟩,⟨false,19571⟩⟩, ⟨⟨true,2107⟩,⟨true,2038⟩⟩,
        ⟨⟨false,198⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2889747024119⟩,⟨false,2890664161351⟩⟩, [
        ⟨⟨false,2880432279926⟩,⟨false,2881343891080⟩⟩,
        ⟨⟨true,213380418400⟩,⟨true,213137837623⟩⟩,
        ⟨⟨false,18573286966⟩,⟨false,18611366942⟩⟩, ⟨⟨true,1745622358⟩,⟨true,1740250048⟩⟩,
        ⟨⟨false,170094149⟩,⟨false,170827331⟩⟩, ⟨⟨true,17196665⟩,⟨true,17098546⟩⟩,
        ⟨⟨false,1753731⟩,⟨false,1766729⟩⟩, ⟨⟨true,184358⟩,⟨true,182594⟩⟩,
        ⟨⟨false,19208⟩,⟨false,19510⟩⟩, ⟨⟨true,2127⟩,⟨true,2011⟩⟩,
        ⟨⟨false,181⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2889747024119⟩,⟨false,2890664161351⟩⟩,
        ⟨⟨true,214254754609⟩,⟨true,214010731883⟩⟩,
        ⟨⟨false,18658616219⟩,⟨false,18696939246⟩⟩, ⟨⟨true,1754237217⟩,⟨true,1748828745⟩⟩,
        ⟨⟨false,170974145⟩,⟨false,171712405⟩⟩, ⟨⟨true,17289005⟩,⟨true,17190194⟩⟩,
        ⟨⟨false,1763389⟩,⟨false,1776483⟩⟩, ⟨⟨true,185396⟩,⟨true,183621⟩⟩,
        ⟨⟨false,19320⟩,⟨false,19620⟩⟩, ⟨⟨true,2139⟩,⟨true,2022⟩⟩,
        ⟨⟨false,182⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3240842285562⟩,⟨false,3241878708631⟩⟩, [
        ⟨⟨false,3231377986235⟩,⟨false,3232409051542⟩⟩,
        ⟨⟨true,204974262127⟩,⟨true,204709265352⟩⟩,
        ⟨⟨false,18871588773⟩,⟨false,18910670453⟩⟩, ⟨⟨true,1733276883⟩,⟨true,1727838937⟩⟩,
        ⟨⟨false,170648904⟩,⟨false,171386902⟩⟩, ⟨⟨true,17170453⟩,⟨true,17071955⟩⟩,
        ⟨⟨false,1754997⟩,⟨false,1768056⟩⟩, ⟨⟨true,184312⟩,⟨true,182500⟩⟩,
        ⟨⟨false,19193⟩,⟨false,19543⟩⟩, ⟨⟨true,2143⟩,⟨true,1979⟩⟩,
        ⟨⟨false,165⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3240842285562⟩,⟨false,3241878708631⟩⟩,
        ⟨⟨true,205842395550⟩,⟨true,205575977514⟩⟩,
        ⟨⟨false,18957197110⟩,⟨false,18996521161⟩⟩, ⟨⟨true,1741878575⟩,⟨true,1736404387⟩⟩,
        ⟨⟨false,171529546⟩,⟨false,172272629⟩⟩, ⟨⟨true,17262762⟩,⟨true,17163571⟩⟩,
        ⟨⟨false,1764655⟩,⟨false,1777812⟩⟩, ⟨⟨true,185350⟩,⟨true,183527⟩⟩,
        ⟨⟨false,19305⟩,⟨false,19653⟩⟩, ⟨⟨true,2155⟩,⟨true,1990⟩⟩,
        ⟨⟨false,166⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3363973429843⟩,⟨false,3365076587589⟩⟩, [
        ⟨⟨false,3354068517860⟩,⟨false,3355166704951⟩⟩,
        ⟨⟨true,194796191543⟩,⟨true,194523802377⟩⟩,
        ⟨⟨false,19750033477⟩,⟨false,19790234719⟩⟩, ⟨⟨true,1654501235⟩,⟨true,1648938498⟩⟩,
        ⟨⟨false,177964844⟩,⟨false,178718079⟩⟩, ⟨⟨true,16469724⟩,⟨true,16369064⟩⟩,
        ⟨⟨false,1823915⟩,⟨false,1837300⟩⟩, ⟨⟨true,177393⟩,⟨true,175509⟩⟩,
        ⟨⟨false,19883⟩,⟨false,20281⟩⟩, ⟨⟨true,2093⟩,⟨true,1880⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3363973429843⟩,⟨false,3365076587589⟩⟩,
        ⟨⟨true,195624814929⟩,⟨true,195351010804⟩⟩,
        ⟨⟨false,19839312492⟩,⟨false,19879755606⟩⟩, ⟨⟨true,1662751139⟩,⟨true,1657152184⟩⟩,
        ⟨⟨false,178880097⟩,⟨false,179638455⟩⟩, ⟨⟨true,16558552⟩,⟨true,16457187⟩⟩,
        ⟨⟨false,1833930⟩,⟨false,1847415⟩⟩, ⟨⟨true,178394⟩,⟨true,176499⟩⟩,
        ⟨⟨false,19998⟩,⟨false,20395⟩⟩, ⟨⟨true,2103⟩,⟨true,1890⟩⟩,
        ⟨⟨false,153⟩,⟨false,347⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,841813590016⟩,⟨false,850403524608⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,841813590016⟩,⟨false,850403524608⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z76B0
