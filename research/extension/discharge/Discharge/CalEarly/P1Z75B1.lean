import Discharge.CalEarly.P1Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z75B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z75D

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

private def midA : Iv := ⟨⟨false,7446955047120⟩,⟨false,7448586021000⟩⟩
private def halfA : Iv := ⟨⟨false,3668227331242⟩,⟨false,3668247273791⟩⟩
private def midB : Iv := ⟨⟨false,14917059906580⟩,⟨false,14918749948053⟩⟩
private def halfB : Iv := ⟨⟨false,3801877528213⟩,⟨false,3801916653266⟩⟩
private def midDiff : Iv := ⟨⟨true,7470163927055⟩,⟨true,7470104859458⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3710781247432⟩,⟨true,3710747513773⟩⟩,
    ⟨⟨false,128648015864⟩,⟨false,128648062438⟩⟩, ⟨⟨false,446757850⟩,⟨false,446849952⟩⟩,
    ⟨⟨true,20125858⟩,⟨true,20124834⟩⟩, ⟨⟨true,494400⟩,⟨true,494309⟩⟩,
    ⟨⟨false,23557⟩,⟨false,23564⟩⟩, ⟨⟨false,538⟩,⟨false,542⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3710748451807⟩,⟨false,3710780323223⟩⟩,
    ⟨⟨false,129451068492⟩,⟨false,129451421735⟩⟩, ⟨⟨false,829315635⟩,⟨false,829395376⟩⟩,
    ⟨⟨true,15607360⟩,⟨true,15606518⟩⟩, ⟨⟨true,780459⟩,⟨true,780403⟩⟩,
    ⟨⟨false,14806⟩,⟨false,14811⟩⟩, ⟨⟨false,824⟩,⟨false,828⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,954207362711⟩,⟨false,954365167069⟩⟩, [
        ⟨⟨false,950297666778⟩,⟨false,950459253804⟩⟩,
        ⟨⟨true,84652162354⟩,⟨true,84600114580⟩⟩, ⟨⟨false,7792378958⟩,⟨false,7802684344⟩⟩,
        ⟨⟨true,741386319⟩,⟨true,739729467⟩⟩, ⟨⟨false,72069187⟩,⟨false,72310832⟩⟩,
        ⟨⟨true,7210191⟩,⟨true,7176731⟩⟩, ⟨⟨false,727781⟩,⟨false,732300⟩⟩,
        ⟨⟨true,75535⟩,⟨true,74908⟩⟩, ⟨⟨false,7795⟩,⟨false,7905⟩⟩, ⟨⟨true,855⟩,⟨true,804⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,954207362711⟩,⟨false,954365167069⟩⟩,
        ⟨⟨true,85023500131⟩,⟨true,84971136076⟩⟩, ⟨⟨false,7828530589⟩,⟨false,7838905543⟩⟩,
        ⟨⟨true,744998174⟩,⟨true,743329909⟩⟩, ⟨⟨false,72434356⟩,⟨false,72677675⟩⟩,
        ⟨⟨true,7248021⟩,⟨true,7214329⟩⟩, ⟨⟨false,731705⟩,⟨false,736252⟩⟩,
        ⟨⟨true,75950⟩,⟨true,75323⟩⟩, ⟨⟨false,7839⟩,⟨false,7950⟩⟩, ⟨⟨true,858⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1635089564088⟩,⟨false,1635294659019⟩⟩, [
        ⟨⟨false,1630746999967⟩,⟨false,1630955483266⟩⟩,
        ⟨⟨true,106113094674⟩,⟨true,106028134431⟩⟩, ⟨⟨false,8656260114⟩,⟨false,8670142643⟩⟩,
        ⟨⟨true,780330364⟩,⟨true,778397481⟩⟩, ⟨⟨false,73902460⟩,⟨false,74164241⟩⟩,
        ⟨⟨true,7301776⟩,⟨true,7266862⟩⟩, ⟨⟨false,732310⟩,⟨false,736964⟩⟩,
        ⟨⟨true,75799⟩,⟨true,75123⟩⟩, ⟨⟨false,7788⟩,⟨false,7946⟩⟩, ⟨⟨true,887⟩,⟨true,788⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1635089564088⟩,⟨false,1635294659019⟩⟩,
        ⟨⟨true,106503883878⟩,⟨true,106418533230⟩⟩, ⟨⟨false,8693330591⟩,⟨false,8707289485⟩⟩,
        ⟨⟨true,783987945⟩,⟨true,782043115⟩⟩, ⟨⟨false,74269912⟩,⟨false,74533402⟩⟩,
        ⟨⟨true,7339726⟩,⟨true,7304578⟩⟩, ⟨⟨false,736241⟩,⟨false,740922⟩⟩,
        ⟨⟨true,76215⟩,⟨true,75538⟩⟩, ⟨⟨false,7832⟩,⟨false,7991⟩⟩, ⟨⟨true,890⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2070177552304⟩,⟨false,2070423993901⟩⟩, [
        ⟨⟨false,2065621542280⟩,⟨false,2065871469947⟩⟩,
        ⟨⟨true,94622716519⟩,⟨true,94515630702⟩⟩, ⟨⟨false,9082176571⟩,⟨false,9097400041⟩⟩,
        ⟨⟨true,762258717⟩,⟨true,760222317⟩⟩, ⟨⟨false,74727270⟩,⟨false,74996635⟩⟩,
        ⟨⟨true,7262400⟩,⟨true,7226917⟩⟩, ⟨⟨false,734233⟩,⟨false,738961⟩⟩,
        ⟨⟨true,75721⟩,⟨true,74997⟩⟩, ⟨⟨false,7775⟩,⟨false,7981⟩⟩, ⟨⟨true,903⟩,⟨true,756⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2070177552304⟩,⟨false,2070423993901⟩⟩,
        ⟨⟨true,95004421532⟩,⟨true,94896980384⟩⟩, ⟨⟨false,9119660633⟩,⟨false,9134962385⟩⟩,
        ⟨⟨true,765896533⟩,⟨true,763848029⟩⟩, ⟨⟨false,75095698⟩,⟨false,75366780⟩⟩,
        ⟨⟨true,7300301⟩,⟨true,7264582⟩⟩, ⟨⟨false,738166⟩,⟨false,742922⟩⟩,
        ⟨⟨true,76137⟩,⟨true,75412⟩⟩, ⟨⟨false,7819⟩,⟨false,8026⟩⟩, ⟨⟨true,906⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2319153157929⟩,⟨false,2319458854491⟩⟩, [
        ⟨⟨false,2313668073396⟩,⟨false,2313977919466⟩⟩,
        ⟨⟨true,73597258673⟩,⟨true,73475009491⟩⟩, ⟨⟨false,10934693324⟩,⟨false,10951856133⟩⟩,
        ⟨⟨true,593071146⟩,⟨true,590790183⟩⟩, ⟨⟨false,90680090⟩,⟨false,90986577⟩⟩,
        ⟨⟨true,5715831⟩,⟨true,5674999⟩⟩, ⟨⟨false,887726⟩,⟨false,893220⟩⟩,
        ⟨⟨true,60197⟩,⟨true,59344⟩⟩, ⟨⟨false,9355⟩,⟨false,9613⟩⟩, ⟨⟨true,761⟩,⟨true,565⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2319153157929⟩,⟨false,2319458854491⟩⟩,
        ⟨⟨true,73894098589⟩,⟨true,73771526490⟩⟩, ⟨⟨false,10980184675⟩,⟨false,10997421102⟩⟩,
        ⟨⟨true,595932799⟩,⟨true,593638915⟩⟩, ⟨⟨false,91125547⟩,⟨false,91433967⟩⟩,
        ⟨⟨true,5745933⟩,⟨true,5704835⟩⟩, ⟨⟨false,892463⟩,⟨false,897988⟩⟩,
        ⟨⟨true,60530⟩,⟨true,59673⟩⟩, ⟨⟨false,9407⟩,⟨false,9668⟩⟩, ⟨⟨true,763⟩,⟨true,568⟩⟩,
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
    ⟨true, ⟨⟨false,2000164886798⟩,⟨false,2000830459268⟩⟩, [
        ⟨⟨false,1991499856198⟩,⟨false,1992161046498⟩⟩,
        ⟨⟨true,182797259035⟩,⟨true,182619909523⟩⟩,
        ⟨⟨false,17276678325⟩,⟨false,17308393635⟩⟩, ⟨⟨true,1684109801⟩,⟨true,1679231197⟩⟩,
        ⟨⟨false,166993267⟩,⟨false,167689899⟩⟩, ⟨⟨true,17022260⟩,⟨true,16926832⟩⟩,
        ⟨⟨false,1743045⟩,⟨false,1755811⟩⟩, ⟨⟨true,183541⟩,⟨true,181832⟩⟩,
        ⟨⟨false,19162⟩,⟨false,19412⟩⟩, ⟨⟨true,2089⟩,⟨true,2021⟩⟩,
        ⟨⟨false,196⟩,⟨false,247⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,2000164886798⟩,⟨false,2000830459268⟩⟩,
        ⟨⟨true,183640867720⟩,⟨true,183462222344⟩⟩,
        ⟨⟨false,17360453042⟩,⟨false,17392398627⟩⟩, ⟨⟨true,1692637525⟩,⟨true,1687723770⟩⟩,
        ⟨⟨false,167867895⟩,⟨false,168569530⟩⟩, ⟨⟨true,17114201⟩,⟨true,17018089⟩⟩,
        ⟨⟨false,1752666⟩,⟨false,1765530⟩⟩, ⟨⟨true,184577⟩,⟨true,182857⟩⟩,
        ⟨⟨false,19272⟩,⟨false,19524⟩⟩, ⟨⟨true,2101⟩,⟨true,2033⟩⟩,
        ⟨⟨false,197⟩,⟨false,248⟩⟩, ⟨⟨true,52⟩,⟨true,3⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2889332470523⟩,⟨false,2890249283012⟩⟩, [
        ⟨⟨false,2880025643699⟩,⟨false,2880936936259⟩⟩,
        ⟨⟨true,213260808391⟩,⟨true,213018291568⟩⟩,
        ⟨⟨false,18557515206⟩,⟨false,18595575336⟩⟩, ⟨⟨true,1743666003⟩,⟨true,1738297871⟩⟩,
        ⟨⟨false,169858188⟩,⟨false,170590633⟩⟩, ⟨⟨true,17168356⟩,⟨true,17070356⟩⟩,
        ⟨⟨false,1750385⟩,⟨false,1763363⟩⟩, ⟨⟨true,183960⟩,⟨true,182197⟩⟩,
        ⟨⟨false,19163⟩,⟨false,19461⟩⟩, ⟨⟨true,2121⟩,⟨true,2005⟩⟩,
        ⟨⟨false,180⟩,⟨false,279⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2889332470523⟩,⟨false,2890249283012⟩⟩,
        ⟨⟨true,214134163247⟩,⟨true,213890205849⟩⟩,
        ⟨⟨false,18642726013⟩,⟨false,18681028924⟩⟩, ⟨⟨true,1752266662⟩,⟨true,1746862415⟩⟩,
        ⟨⟨false,170736510⟩,⟨false,171474021⟩⟩, ⟨⟨true,17260495⟩,⟨true,17161804⟩⟩,
        ⟨⟨false,1760015⟩,⟨false,1773092⟩⟩, ⟨⟨true,184996⟩,⟨true,183222⟩⟩,
        ⟨⟨false,19273⟩,⟨false,19573⟩⟩, ⟨⟨true,2133⟩,⟨true,2017⟩⟩,
        ⟨⟨false,181⟩,⟨false,280⟩⟩, ⟨⟨true,84⟩,⟨false,13⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3240444906225⟩,⟨false,3241480982895⟩⟩, [
        ⟨⟨false,3230988267707⟩,⟨false,3232018993428⟩⟩,
        ⟨⟨true,204843886662⟩,⟨true,204578953121⟩⟩,
        ⟨⟨false,18856328798⟩,⟨false,18895391191⟩⟩, ⟨⟨true,1731293517⟩,⟨true,1725859668⟩⟩,
        ⟨⟨false,170414427⟩,⟨false,171151692⟩⟩, ⟨⟨true,17142059⟩,⟨true,17043682⟩⟩,
        ⟨⟨false,1751654⟩,⟨false,1764697⟩⟩, ⟨⟨true,183914⟩,⟨true,182103⟩⟩,
        ⟨⟨false,19148⟩,⟨false,19494⟩⟩, ⟨⟨true,2137⟩,⟨true,1973⟩⟩,
        ⟨⟨false,164⟩,⟨false,311⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3240444906225⟩,⟨false,3241480982895⟩⟩,
        ⟨⟨true,205711025179⟩,⟨true,205444671782⟩⟩,
        ⟨⟨false,18941819432⟩,⟨false,18981123920⟩⟩, ⟨⟨true,1739880972⟩,⟨true,1734410919⟩⟩,
        ⟨⟨false,171293394⟩,⟨false,172035733⟩⟩, ⟨⟨true,17234166⟩,⟨true,17135099⟩⟩,
        ⟨⟨false,1761286⟩,⟨false,1774427⟩⟩, ⟨⟨true,184950⟩,⟨true,183128⟩⟩,
        ⟨⟨false,19258⟩,⟨false,19606⟩⟩, ⟨⟨true,2149⟩,⟨true,1985⟩⟩,
        ⟨⟨false,165⟩,⟨false,312⟩⟩, ⟨⟨true,100⟩,⟨false,45⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3363596494647⟩,⟨false,3364699305445⟩⟩, [
        ⟨⟨false,3353698871649⟩,⟨false,3354796718852⟩⟩,
        ⟨⟨true,194660555155⟩,⟨true,194388227346⟩⟩,
        ⟨⟨false,19735513912⟩,⟨false,19775696618⟩⟩, ⟨⟨true,1652427719⟩,⟨true,1646868953⟩⟩,
        ⟨⟨false,177740801⟩,⟨false,178493321⟩⟩, ⟨⟨true,16440144⟩,⟨true,16339601⟩⟩,
        ⟨⟨false,1820705⟩,⟨false,1834077⟩⟩, ⟨⟨true,176981⟩,⟨true,175094⟩⟩,
        ⟨⟨false,19838⟩,⟨false,20234⟩⟩, ⟨⟨true,2086⟩,⟨true,1873⟩⟩,
        ⟨⟨false,151⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3363596494647⟩,⟨false,3364699305445⟩⟩,
        ⟨⟨true,195488138376⟩,⟨true,195214397016⟩⟩,
        ⟨⟨false,19824680459⟩,⟨false,19865104766⟩⟩, ⟨⟨true,1660662785⟩,⟨true,1655067847⟩⟩,
        ⟨⟨false,178654448⟩,⟨false,179412076⟩⟩, ⟨⟨true,16528762⟩,⟨true,16427519⟩⟩,
        ⟨⟨false,1830694⟩,⟨false,1844166⟩⟩, ⟨⟨true,177981⟩,⟨true,176083⟩⟩,
        ⟨⟨false,19951⟩,⟨false,20350⟩⟩, ⟨⟨true,2097⟩,⟨true,1885⟩⟩,
        ⟨⟨false,152⟩,⟨false,348⟩⟩, ⟨⟨true,116⟩,⟨false,77⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨false,833223655424⟩,⟨false,841813590016⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,833223655424⟩,⟨false,841813590016⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z75B1
