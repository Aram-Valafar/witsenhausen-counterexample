import Discharge.CalEarly.P1Z13D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z13B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z13D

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

private def midA : Iv := ⟨⟨false,7129078904915⟩,⟨false,7132340844012⟩⟩
private def halfA : Iv := ⟨⟨false,3664421086859⟩,⟨false,3664460967587⟩⟩
private def midB : Iv := ⟨⟨false,14587824982833⟩,⟨false,14591205048677⟩⟩
private def halfB : Iv := ⟨⟨false,3794324991053⟩,⟨false,3794403237082⟩⟩
private def midDiff : Iv := ⟨⟨true,7458864204666⟩,⟨true,7458746077914⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3704677494125⟩,⟨true,3704615429595⟩⟩,
    ⟨⟨false,128639624224⟩,⟨false,128639717327⟩⟩, ⟨⟨false,428858057⟩,⟨false,429042251⟩⟩,
    ⟨⟨true,20322520⟩,⟨true,20320478⟩⟩, ⟨⟨true,477831⟩,⟨true,477653⟩⟩,
    ⟨⟨false,23997⟩,⟨false,24007⟩⟩, ⟨⟨false,522⟩,⟨false,526⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3704611930583⟩,⟨false,3704681048488⟩⟩,
    ⟨⟨false,129383954955⟩,⟨false,129384661337⟩⟩, ⟨⟨false,813800068⟩,⟨false,813959542⟩⟩,
    ⟨⟨true,15767596⟩,⟨true,15765917⟩⟩, ⟨⟨true,770465⟩,⟨true,770357⟩⟩,
    ⟨⟨false,15074⟩,⟨false,15080⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,926207058154⟩,⟨false,926505525493⟩⟩, [
        ⟨⟨false,922417528392⟩,⟨false,922721172801⟩⟩,
        ⟨⟨true,82118519052⟩,⟨true,82031858173⟩⟩, ⟨⟨false,7548711816⟩,⟨false,7564062060⟩⟩,
        ⟨⟨true,718311424⟩,⟨true,716016061⟩⟩, ⟨⟨false,69711238⟩,⟨false,70029322⟩⟩,
        ⟨⟨true,6980395⟩,⟨true,6938019⟩⟩, ⟨⟨false,703254⟩,⟨false,708798⟩⟩,
        ⟨⟨true,73098⟩,⟨true,72362⟩⟩, ⟨⟨false,7526⟩,⟨false,7649⟩⟩, ⟨⟨true,825⟩,⟨true,773⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,926207058154⟩,⟨false,926505525493⟩⟩,
        ⟨⟨true,82478102588⟩,⟨true,82391180811⟩⟩, ⟨⟨false,7583699135⟩,⟨false,7599121781⟩⟩,
        ⟨⟨true,721806354⟩,⟨true,719498540⟩⟩, ⟨⟨false,70064275⟩,⟨false,70384212⟩⟩,
        ⟨⟨true,7016989⟩,⟨true,6974350⟩⟩, ⟨⟨false,707042⟩,⟨false,712618⟩⟩,
        ⟨⟨true,73501⟩,⟨true,72760⟩⟩, ⟨⟨false,7569⟩,⟨false,7692⟩⟩, ⟨⟨true,830⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1600007860172⟩,⟨false,1600386107657⟩⟩, [
        ⟨⟨false,1595791417998⟩,⟨false,1596175381407⟩⟩,
        ⟨⟨true,103301902998⟩,⟨true,103164396061⟩⟩, ⟨⟨false,8399216450⟩,⟨false,8419222678⟩⟩,
        ⟨⟨true,756678021⟩,⟨true,754043438⟩⟩, ⟨⟨false,71512702⟩,⟨false,71854588⟩⟩,
        ⟨⟨true,7070574⟩,⟨true,7026528⟩⟩, ⟨⟨false,707697⟩,⟨false,713391⟩⟩,
        ⟨⟨true,73359⟩,⟨true,72573⟩⟩, ⟨⟨false,7519⟩,⟨false,7690⟩⟩, ⟨⟨true,857⟩,⟨true,757⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1600007860172⟩,⟨false,1600386107657⟩⟩,
        ⟨⟨true,103680627251⟩,⟨true,103542797240⟩⟩, ⟨⟨false,8435107686⟩,⟨false,8455192973⟩⟩,
        ⟨⟨true,760217920⟩,⟨true,757570350⟩⟩, ⟨⟨false,71867980⟩,⟨false,72211758⟩⟩,
        ⟨⟨true,7107286⟩,⟨true,7062975⟩⟩, ⟨⟨false,711490⟩,⟨false,717218⟩⟩,
        ⟨⟨true,73762⟩,⟨true,72972⟩⟩, ⟨⟨false,7562⟩,⟨false,7733⟩⟩, ⟨⟨true,862⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2039051600149⟩,⟨false,2039489315377⟩⟩, [
        ⟨⟨false,2034618503783⟩,⟨false,2035062312063⟩⟩,
        ⟨⟨true,91671762686⟩,⟨true,91500082950⟩⟩, ⟨⟨false,8830936833⟩,⟨false,8852943964⟩⟩,
        ⟨⟨true,738346916⟩,⟨true,735571773⟩⟩, ⟨⟨false,72349642⟩,⟨false,72701232⟩⟩,
        ⟨⟨true,7030613⟩,⟨true,6985876⟩⟩, ⟨⟨false,709648⟩,⟨false,715423⟩⟩,
        ⟨⟨true,73279⟩,⟨true,72445⟩⟩, ⟨⟨false,7506⟩,⟨false,7725⟩⟩, ⟨⟨true,873⟩,⟨true,725⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2039051600149⟩,⟨false,2039489315377⟩⟩,
        ⟨⟨true,92041260871⟩,⟨true,91869298769⟩⟩, ⟨⟨false,8867248208⟩,⟨false,8889336408⟩⟩,
        ⟨⟨true,741866738⟩,⟨true,739078432⟩⟩, ⟨⟨false,72705913⟩,⟨false,73059404⟩⟩,
        ⟨⟨true,7067277⟩,⟨true,7022273⟩⟩, ⟨⟨false,713443⟩,⟨false,719253⟩⟩,
        ⟨⟨true,73682⟩,⟨true,72844⟩⟩, ⟨⟨false,7549⟩,⟨false,7768⟩⟩, ⟨⟨true,878⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2295283834052⟩,⟨false,2295818440192⟩⟩, [
        ⟨⟨false,2289892676297⟩,⟨false,2290434456007⟩⟩,
        ⟨⟨true,70017846627⟩,⟨true,69820623394⟩⟩, ⟨⟨false,10740147653⟩,⟨false,10765560916⟩⟩,
        ⟨⟨true,563878172⟩,⟨true,560672529⟩⟩, ⟨⟨false,88808370⟩,⟨false,89219437⟩⟩,
        ⟨⟨true,5434418⟩,⟨true,5381713⟩⟩, ⟨⟨false,868108⟩,⟨false,874950⟩⟩,
        ⟨⟨true,57250⟩,⟨true,56251⟩⟩, ⟨⟨false,9138⟩,⟨false,9414⟩⟩, ⟨⟨true,726⟩,⟨true,528⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2295283834052⟩,⟨false,2295818440192⟩⟩,
        ⟨⟨true,70299780070⟩,⟨true,70102319347⟩⟩, ⟨⟨false,10784724948⟩,⟨false,10810215708⟩⟩,
        ⟨⟨true,566596523⟩,⟨true,563376447⟩⟩, ⟨⟨false,89244205⟩,⟨false,89657454⟩⟩,
        ⟨⟨true,5463023⟩,⟨true,5410011⟩⟩, ⟨⟨false,872734⟩,⟨false,879616⟩⟩,
        ⟨⟨true,57564⟩,⟨true,56563⟩⟩, ⟨⟨false,9188⟩,⟨false,9466⟩⟩, ⟨⟨true,729⟩,⟨true,532⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1932190781700⟩,⟨false,1933159939604⟩⟩, [
        ⟨⟨false,1923844814414⟩,⟨false,1924814395047⟩⟩,
        ⟨⟨true,176345107096⟩,⟨true,176078449598⟩⟩,
        ⟨⟨false,16628587407⟩,⟨false,16673955702⟩⟩, ⟨⟨true,1620325699⟩,⟨true,1613660566⟩⟩,
        ⟨⟨false,160240323⟩,⟨false,161156500⟩⟩, ⟨⟨true,16342545⟩,⟨true,16220944⟩⟩,
        ⟨⟨false,1668338⟩,⟨false,1684172⟩⟩, ⟨⟨true,175906⟩,⟨true,173846⟩⟩,
        ⟨⟨false,18300⟩,⟨false,18594⟩⟩, ⟨⟨true,1998⟩,⟨true,1926⟩⟩,
        ⟨⟨false,185⟩,⟨false,237⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1932190781700⟩,⟨false,1933159939604⟩⟩,
        ⟨⟨true,177156189337⟩,⟨true,176888437098⟩⟩,
        ⟨⟨false,16709029302⟩,⟨false,16754631874⟩⟩, ⟨⟨true,1628507349⟩,⟨true,1621804436⟩⟩,
        ⟨⟨false,161078020⟩,⟨false,161999675⟩⟩, ⟨⟨true,16430606⟩,⟨true,16308253⟩⟩,
        ⟨⟨false,1677534⟩,⟨false,1693478⟩⟩, ⟨⟨true,176896⟩,⟨true,174824⟩⟩,
        ⟨⟨false,18404⟩,⟨false,18697⟩⟩, ⟨⟨true,2011⟩,⟨true,1936⟩⟩,
        ⟨⟨false,188⟩,⟨false,239⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2810085710233⟩,⟨false,2811349223441⟩⟩, [
        ⟨⟨false,2801109805271⟩,⟨false,2802373611754⟩⟩,
        ⟨⟨true,206311048539⟩,⟨true,205948928574⟩⟩,
        ⟨⟨false,17883726466⟩,⟨false,17937417392⟩⟩, ⟨⟨true,1678695790⟩,⟨true,1671420329⟩⟩,
        ⟨⟨false,163036830⟩,⟨false,163996010⟩⟩, ⟨⟨true,16485411⟩,⟨true,16360812⟩⟩,
        ⟨⟨false,1675477⟩,⟨false,1691553⟩⟩, ⟨⟨true,176315⟩,⟨true,174200⟩⟩,
        ⟨⟨false,18301⟩,⟨false,18643⟩⟩, ⟨⟨true,2030⟩,⟨true,1910⟩⟩,
        ⟨⟨false,169⟩,⟨false,269⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2810085710233⟩,⟨false,2811349223441⟩⟩,
        ⟨⟨true,207151241626⟩,⟨true,206787905375⟩⟩,
        ⟨⟨false,17965572128⟩,⟨false,18019509614⟩⟩, ⟨⟨true,1686948668⟩,⟨true,1679634432⟩⟩,
        ⟨⟨false,163878121⟩,⟨false,164842853⟩⟩, ⟨⟨true,16573663⟩,⟨true,16448312⟩⟩,
        ⟨⟨false,1684685⟩,⟨false,1700867⟩⟩, ⟨⟨true,177306⟩,⟨true,175178⟩⟩,
        ⟨⟨false,18405⟩,⟨false,18746⟩⟩, ⟨⟨true,2043⟩,⟨true,1920⟩⟩,
        ⟨⟨false,172⟩,⟨false,271⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3164540844680⟩,⟨false,3165936863777⟩⟩, [
        ⟨⟨false,3155412497242⟩,⟨false,3156809254962⟩⟩,
        ⟨⟨true,197777837511⟩,⟨true,197380644510⟩⟩,
        ⟨⟨false,18187215049⟩,⟨false,18242523588⟩⟩, ⟨⟨true,1666118483⟩,⟨true,1658743723⟩⟩,
        ⟨⟨false,163602532⟩,⟨false,164568405⟩⟩, ⟨⟨true,16458660⟩,⟨true,16333583⟩⟩,
        ⟨⟨false,1676769⟩,⟨false,1692916⟩⟩, ⟨⟨true,176269⟩,⟨true,174105⟩⟩,
        ⟨⟨false,18286⟩,⟨false,18676⟩⟩, ⟨⟨true,2046⟩,⟨true,1878⟩⟩,
        ⟨⟨false,153⟩,⟨false,301⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3164540844680⟩,⟨false,3165936863777⟩⟩,
        ⟨⟨true,198611700847⟩,⟨true,198213317394⟩⟩,
        ⟨⟨false,18269345636⟩,⟨false,18324900262⟩⟩, ⟨⟨true,1674357907⟩,⟨true,1666944277⟩⟩,
        ⟨⟨false,164444479⟩,⟨false,165415917⟩⟩, ⟨⟨true,16546882⟩,⟨true,16421050⟩⟩,
        ⟨⟨false,1685980⟩,⟨false,1702230⟩⟩, ⟨⟨true,177260⟩,⟨true,175083⟩⟩,
        ⟨⟨false,18390⟩,⟨false,18779⟩⟩, ⟨⟨true,2059⟩,⟨true,1888⟩⟩,
        ⟨⟨false,156⟩,⟨false,303⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3291710994281⟩,⟨false,3293194780245⟩⟩, [
        ⟨⟨false,3282126260528⟩,⟨false,3283611460690⟩⟩,
        ⟨⟨true,187254646786⟩,⟨true,186843629141⟩⟩,
        ⟨⟨false,19096391911⟩,⟨false,19153735771⟩⟩, ⟨⟨true,1584510871⟩,⟨true,1576899236⟩⟩,
        ⟨⟨false,171187416⟩,⟨false,172181718⟩⟩, ⟨⟨true,15731717⟩,⟨true,15602942⟩⟩,
        ⟨⟨false,1748298⟩,⟨false,1764950⟩⟩, ⟨⟨true,169084⟩,⟨true,166827⟩⟩,
        ⟨⟨false,19002⟩,⟨false,19444⟩⟩, ⟨⟨true,1992⟩,⟨true,1776⟩⟩,
        ⟨⟨false,141⟩,⟨false,337⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3291710994281⟩,⟨false,3293194780245⟩⟩,
        ⟨⟨true,188047549305⟩,⟨true,187635354355⟩⟩,
        ⟨⟨false,19182330955⟩,⟨false,19239921051⟩⟩, ⟨⟨true,1592385076⟩,⟨true,1584734413⟩⟩,
        ⟨⟨false,172065306⟩,⟨false,173065252⟩⟩, ⟨⟨true,15816322⟩,⟨true,15686779⟩⟩,
        ⟨⟨false,1757880⟩,⟨false,1774636⟩⟩, ⟨⟨true,170037⟩,⟨true,167767⟩⟩,
        ⟨⟨false,19111⟩,⟨false,19550⟩⟩, ⟨⟨true,2005⟩,⟨true,1786⟩⟩,
        ⟨⟨false,144⟩,⟨false,339⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨true,841813590016⟩,⟨true,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,841813590016⟩,⟨true,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z13B1
